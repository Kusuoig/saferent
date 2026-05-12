import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../providers/rentals_providers.dart';

class PaymentPage extends ConsumerStatefulWidget {
  final String id;

  const PaymentPage({super.key, required this.id});

  @override
  ConsumerState<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends ConsumerState<PaymentPage> {
  bool _isLoading = false;
  String? _error;

  Future<void> _handlePayment(double totalAmount) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // 1. Create Payment Intent via Edge Function
      final response = await Supabase.instance.client.functions.invoke(
        'create-payment-intent',
        body: {
          'rentalId': widget.id,
          'amount': totalAmount,
          'currency': 'mxn',
        },
      );

      if (response.status != 200 || response.data['error'] != null) {
        throw Exception(response.data['error']?['message'] ?? 'Failed to create payment intent');
      }

      final clientSecret = response.data['clientSecret'] as String;

      // 2. Initialize Payment Sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'SafeRent',
        ),
      );

      // 3. Present Payment Sheet
      await Stripe.instance.presentPaymentSheet();

      // 4. Confirm Rental via Edge Function
      final confirmResponse = await Supabase.instance.client.functions.invoke(
        'confirm-rental',
        body: {'rentalId': widget.id},
      );

      if (confirmResponse.status != 200 || confirmResponse.data['error'] != null) {
        throw Exception(confirmResponse.data['error']?['message'] ?? 'Failed to confirm rental');
      }

      if (!mounted) return;

      // Refresh providers
      ref.invalidate(rentalDetailProvider(widget.id));
      ref.invalidate(myRentalsProvider);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Pago realizado con éxito!')),
      );

      context.pushReplacement('/rentals/${widget.id}');
    } on StripeException catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Pago cancelado o fallido: ${e.error.localizedMessage}');
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final rentalAsync = ref.watch(rentalDetailProvider(widget.id));

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Pago'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: rentalAsync.when(
        data: (rental) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Resumen', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colors.rose100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(rental.listing?.title ?? 'Artículo', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 8),
                      Text(
                        '${rental.startDate.day}/${rental.startDate.month} al ${rental.endDate.day}/${rental.endDate.month}',
                        style: TextStyle(color: colors.textMuted),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total a pagar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text(
                            '\$${rental.totalAmount.toStringAsFixed(2)} MXN',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: colors.darkMaroon),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                if (_error != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 24),
                    decoration: BoxDecoration(
                      color: colors.rose200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, color: colors.error),
                        const SizedBox(width: 8),
                        Expanded(child: Text(_error!, style: TextStyle(color: colors.error))),
                      ],
                    ),
                  ),
                const Text('Pagar con tarjeta', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('El pago se procesará de forma segura a través de Stripe.', style: TextStyle(color: colors.textMuted)),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : () => _handlePayment(rental.totalAmount),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.darkMaroon,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: _isLoading 
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text('Confirmar pago'),
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err', style: TextStyle(color: colors.error))),
      ),
    );
  }
}
