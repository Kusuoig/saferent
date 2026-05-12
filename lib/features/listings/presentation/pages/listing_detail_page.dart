import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/shared/widgets/star_rating_widget.dart';
import 'package:saferent/shared/widgets/user_avatar_widget.dart';
import '../../domain/entities/listing_entity.dart';
import '../providers/listings_providers.dart';

class ListingDetailPage extends ConsumerWidget {
  final String id;

  const ListingDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final listingAsync = ref.watch(listingDetailProvider(id));

    return Scaffold(
      backgroundColor: Colors.white,
      body: listingAsync.when(
        data: (listing) => _buildContent(context, colors, listing),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err', style: TextStyle(color: colors.error))),
      ),
      bottomNavigationBar: listingAsync.value != null 
          ? _buildBottomBar(context, colors, listingAsync.value!) 
          : null,
    );
  }

  Widget _buildContent(BuildContext context, SafeRentColors colors, ListingEntity listing) {
    final images = listing.images ?? [];
    
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 300,
          pinned: true,
          backgroundColor: Colors.white,
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => context.pop(),
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.favorite_border, color: Colors.white),
                  onPressed: () {},
                ),
              ),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: images.isNotEmpty
                ? PageView.builder(
                    itemCount: images.length,
                    itemBuilder: (context, index) {
                      return CachedNetworkImage(
                        imageUrl: images[index].url,
                        fit: BoxFit.cover,
                      );
                    },
                  )
                : Container(color: colors.rose100, child: const Icon(Icons.image_not_supported, size: 64)),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        listing.title,
                        style: const TextStyle(
                          fontFamily: 'PlayfairDisplay',
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: colors.rose200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        listing.condition.label,
                        style: TextStyle(
                          color: colors.darkMaroon,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildOwnerRow(context, colors, listing),
                const SizedBox(height: 16),
                Divider(color: colors.divider),
                const SizedBox(height: 16),
                _buildPriceSection(colors, listing),
                const SizedBox(height: 24),
                const Text(
                  'Descripción',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  listing.description,
                  style: TextStyle(color: colors.textMuted, height: 1.5),
                ),
                const SizedBox(height: 16),
                Chip(
                  avatar: Icon(Icons.location_on, color: colors.darkMaroon, size: 16),
                  label: Text('${listing.locationCity}, ${listing.locationState}'),
                  backgroundColor: colors.rose100,
                  side: BorderSide.none,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Reseñas',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 8),
                const StarRatingWidget.display(4.5, count: 12),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOwnerRow(BuildContext context, SafeRentColors colors, ListingEntity listing) {
    return Row(
      children: [
        UserAvatarWidget(
          avatarUrl: listing.owner?.avatarUrl,
          fullName: listing.owner?.fullName ?? 'Usuario',
          size: 48,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                listing.owner?.fullName ?? 'Usuario',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const StarRatingWidget.display(4.8),
            ],
          ),
        ),
        TextButton(
          onPressed: () {
            if (listing.owner != null) {
              context.push('/profile/${listing.owner!.id}');
            }
          },
          child: Text('Ver perfil', style: TextStyle(color: colors.darkMaroon)),
        ),
      ],
    );
  }

  Widget _buildPriceSection(SafeRentColors colors, ListingEntity listing) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.rose100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Precio por día'),
              Text(
                '\$${listing.dailyPrice.toStringAsFixed(2)} MXN',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          if (listing.weeklyPrice != null) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Precio por semana'),
                Text(
                  '\$${listing.weeklyPrice!.toStringAsFixed(2)} MXN',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ],
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Depósito en garantía', style: TextStyle(color: colors.textMuted)),
              Text(
                '\$${listing.depositAmount.toStringAsFixed(2)} MXN',
                style: TextStyle(color: colors.textMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, SafeRentColors colors, ListingEntity listing) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '\$${listing.dailyPrice.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: colors.darkMaroon,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                Text('por día', style: TextStyle(color: colors.textMuted, fontSize: 12)),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to rental creation flow
                  // context.push('/rentals/create', extra: listing);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.darkMaroon,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Rentar ahora', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
