import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.7.1"
import Stripe from "https://esm.sh/stripe@11.1.0?target=deno"

const stripe = new Stripe(Deno.env.get('STRIPE_SECRET_KEY') as string, {
  apiVersion: '2022-11-15',
  httpClient: Stripe.createFetchHttpClient(),
})

serve(async (req) => {
  try {
    const { rentalId, reason } = await req.json()
    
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
      .select('*, payments(*)')
      .eq('id', rentalId)
      .single()

    if (rentalError || !rental) throw new Error('Rental not found')
    if (rental.renter_id !== user.id && rental.owner_id !== user.id) throw new Error('Unauthorized for this rental')

    const payment = rental.payments.find((p: any) => p.type === 'rental' && p.status === 'succeeded')
    if (!payment || !payment.stripe_charge_id) throw new Error('No successful payment found for this rental')

    const refund = await stripe.refunds.create({
      charge: payment.stripe_charge_id,
      reason: reason as any,
    })

    await supabaseClient.from('payments').update({ status: 'refunded' }).eq('id', payment.id)

    await supabaseClient.from('payments').insert({
      rental_id: rentalId,
      payer_id: user.id,
      amount: refund.amount / 100,
      currency: refund.currency,
      stripe_payment_intent_id: payment.payment_intent,
      stripe_charge_id: refund.id,
      status: 'succeeded',
      type: 'refund'
    })

    const { data: updatedRental } = await supabaseClient
      .from('rentals')
      .update({ status: 'cancelled' })
      .eq('id', rentalId)
      .select()
      .single()

    return new Response(JSON.stringify({ success: true, refund, rental: updatedRental }), {
      headers: { "Content-Type": "application/json" },
      status: 200,
    })
  } catch (error: any) {
    return new Response(JSON.stringify({ error: { message: error.message } }), {
      headers: { "Content-Type": "application/json" },
      status: 400,
    })
  }
})
