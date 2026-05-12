import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.7.1"
import Stripe from "https://esm.sh/stripe@11.1.0?target=deno"

const stripe = new Stripe(Deno.env.get('STRIPE_SECRET_KEY') as string, {
  apiVersion: '2022-11-15',
  httpClient: Stripe.createFetchHttpClient(),
})

serve(async (req) => {
  try {
    const { rentalId, amount, currency } = await req.json()
    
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
      .select('*, profiles!renter_id(stripe_customer_id)')
      .eq('id', rentalId)
      .single()

    if (rentalError || !rental) throw new Error('Rental not found')
    if (rental.renter_id !== user.id) throw new Error('Unauthorized for this rental')

    let customerId = rental.profiles?.stripe_customer_id
    if (!customerId) {
      const customer = await stripe.customers.create({
        metadata: { supabase_user_id: user.id }
      })
      customerId = customer.id
      await supabaseClient.from('profiles').update({ stripe_customer_id: customerId }).eq('id', user.id)
    }

    const paymentIntent = await stripe.paymentIntents.create({
      amount: Math.round(amount * 100), // convert to cents if not already
      currency: currency || 'mxn',
      customer: customerId,
      metadata: { rentalId }
    })

    await supabaseClient
      .from('rentals')
      .update({ stripe_payment_intent_id: paymentIntent.id })
      .eq('id', rentalId)

    return new Response(
      JSON.stringify({ clientSecret: paymentIntent.client_secret }),
      { headers: { "Content-Type": "application/json" }, status: 200 },
    )
  } catch (error: any) {
    return new Response(JSON.stringify({ error: { message: error.message } }), {
      headers: { "Content-Type": "application/json" },
      status: 400,
    })
  }
})
