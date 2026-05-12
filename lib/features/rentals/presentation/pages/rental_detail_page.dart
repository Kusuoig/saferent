import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/shared/widgets/user_avatar_widget.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/rental_entity.dart';
import '../providers/rentals_providers.dart';

class RentalDetailPage extends ConsumerWidget {
  final String id;

  const RentalDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final rentalAsync = ref.watch(rentalDetailProvider(id));
    final currentUserId = Supabase.instance.client.auth.currentUser?.id;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Detalle de Renta'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: rentalAsync.when(
        data: (rental) {
          final isOwner = currentUserId == rental.ownerId;
          final isRenter = currentUserId == rental.renterId;
          final listing = rental.listing;
          final image = listing?.images?.isNotEmpty == true ? listing!.images!.first.url : null;
          final days = rental.endDate.difference(rental.startDate).inDays;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status Chip
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: rental.status.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    rental.status.label.toUpperCase(),
                    style: TextStyle(
                      color: rental.status == RentalStatus.cancelled ? colors.rose700 : rental.status.color,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                
                // Listing Info
                Row(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: colors.rose200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: image != null
                          ? CachedNetworkImage(imageUrl: image, fit: BoxFit.cover)
                          : Icon(Icons.inventory_2_outlined, color: colors.rose400),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            listing?.title ?? 'Artículo',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.calendar_today, size: 14, color: colors.textMuted),
                              const SizedBox(width: 4),
                              Text(
                                '${rental.startDate.day}/${rental.startDate.month} - ${rental.endDate.day}/${rental.endDate.month} ($days días)',
                                style: TextStyle(color: colors.textMuted),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Divider(color: colors.divider),
                const SizedBox(height: 24),

                // Other Party Info
                Text(
                  isOwner ? 'Arrendatario' : 'Propietario',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    UserAvatarWidget(
                      avatarUrl: isOwner ? rental.renter?.avatarUrl : rental.owner?.avatarUrl,
                      fullName: isOwner ? rental.renter?.fullName : rental.owner?.fullName,
                      size: 48,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        (isOwner ? rental.renter?.fullName : rental.owner?.fullName) ?? 'Usuario',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        // Handle contact
                      },
                      icon: Icon(Icons.chat_bubble_outline, color: colors.darkMaroon),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Divider(color: colors.divider),
                const SizedBox(height: 24),

                // Price Breakdown
                const Text('Desglose de precio', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colors.rose100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _buildPriceRow('Subtotal', rental.totalAmount - (listing?.depositAmount ?? 0), colors),
                      const SizedBox(height: 8),
                      _buildPriceRow('Depósito', listing?.depositAmount ?? 0, colors),
                      const SizedBox(height: 8),
                      _buildPriceRow('Tarifa por servicio', rental.totalAmount * 0.10, colors),
                      const SizedBox(height: 16),
                      Divider(color: colors.divider),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text(
                            '\$${rental.totalAmount.toStringAsFixed(2)} MXN',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: colors.darkMaroon),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Actions based on status
                if (rental.status == RentalStatus.pending && isRenter)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.push('/rentals/${rental.id}/payment'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.darkMaroon,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Proceder al pago'),
                    ),
                  ),

                if (rental.status == RentalStatus.pending && isRenter)
                   const SizedBox(height: 16),

                if (rental.status == RentalStatus.pending)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                         ref.read(updateRentalStatusProvider.notifier).updateStatus(rental.id, RentalStatus.cancelled);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colors.rose600,
                        side: BorderSide(color: colors.rose600),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Cancelar Renta'),
                    ),
                  ),

                if (rental.status == RentalStatus.confirmed && isOwner)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                         ref.read(updateRentalStatusProvider.notifier).updateStatus(rental.id, RentalStatus.active);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.darkMaroon,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Confirmar entrega'),
                    ),
                  ),
                
                if (rental.status == RentalStatus.completed)
                   SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.push('/rentals/${rental.id}/review'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.darkMaroon,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Dejar reseña'),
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

  Widget _buildPriceRow(String label, double amount, SafeRentColors colors) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: colors.textMuted)),
        Text('\$${amount.toStringAsFixed(2)}', style: TextStyle(color: colors.textMuted)),
      ],
    );
  }
}
