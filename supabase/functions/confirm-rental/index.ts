import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.7.1"
import Stripe from "https://esm.sh/stripe@11.1.0?target=deno"

const stripe = new Stripe(Deno.env.get('STRIPE_SECRET_KEY') as string, {
  apiVersion: '2022-11-15',
  httpClient: Stripe.createFetchHttpClient(),
})

serve(async (req) => {
  try {
    const { rentalId } = await req.json()
    
    const supabaseClient = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? ''
    )

    const authHeader = req.headers.get('Authorization')!
    const token = authHeader.replace('Bearer ', '')
    const { data: { user }, error: userError } = await supabaseClient.auth.getUser(token)

    if (userError || !user) throw new Error('Unauthorized')

    const { data: rental, error: rentalError } = await supabaseClient
      .from('rentals')
      .select('*')
      .eq('id', rentalId)
      .single()

    if (rentalError || !rental) throw new Error('Rental not found')
    if (rental.renter_id !== user.id) throw new Error('Unauthorized for this rental')

    const paymentIntent = await stripe.paymentIntents.retrieve(rental.stripe_payment_intent_id)

    if (paymentIntent.status === 'succeeded') {
      const { data: updatedRental } = await supabaseClient
        .from('rentals')
        .update({ status: 'confirmed' })
        .eq('id', rentalId)
        .select()
        .single()

      await supabaseClient.from('payments').insert({
        rental_id: rentalId,
        payer_id: user.id,
        amount: paymentIntent.amount / 100,
        currency: paymentIntent.currency,
        stripe_payment_intent_id: paymentIntent.id,
        stripe_charge_id: paymentIntent.latest_charge,
        status: 'succeeded',
        type: 'rental'
      })

      await supabaseClient.from('notifications').insert({
        user_id: rental.owner_id,
        type: 'rental',
        title: 'Nueva reserva confirmada',
        body: 'Tienes una nueva reserva confirmada.',
      })

      return new Response(JSON.stringify({ success: true, rental: updatedRental }), {
        headers: { "Content-Type": "application/json" },
        status: 200,
      })
    } else {
      throw new Error(`Payment not successful. Status: ${paymentIntent.status}`)
    }
  } catch (error: any) {
    return new Response(JSON.stringify({ error: { message: error.message } }), {
      headers: { "Content-Type": "application/json" },
      status: 400,
    })
  }
})
