import 'package:flutter/material.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/features/listings/domain/entities/listing_entity.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ListingCard extends StatelessWidget {
  final ListingEntity listing;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
  final bool isFavorited;

  const ListingCard({
    super.key,
    required this.listing,
    this.onTap,
    this.onFavoriteTap,
    this.isFavorited = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final firstImage = listing.images?.isNotEmpty == true ? listing.images!.first.url : null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.rose200,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 4 / 3,
                  child: firstImage != null
                      ? CachedNetworkImage(
                          imageUrl: firstImage,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: colors.rose100,
                            child: const Center(child: CircularProgressIndicator()),
                          ),
                          errorWidget: (context, url, error) => _buildPlaceholder(colors),
                        )
                      : _buildPlaceholder(colors),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: Icon(
                      isFavorited ? Icons.favorite : Icons.favorite_border,
                      color: isFavorited ? colors.rose600 : Colors.white,
                    ),
                    onPressed: onFavoriteTap,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    listing.title,
                    style: const TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 14, color: colors.textMuted),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          listing.locationCity,
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.textMuted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${listing.dailyPrice.toStringAsFixed(2)}/día',
                        style: TextStyle(
                          color: colors.darkMaroon,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      _ConditionBadge(condition: listing.condition),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder(SafeRentColors colors) {
    return Container(
      color: colors.rose100,
      child: Center(
        child: Icon(Icons.inventory_2_outlined, color: colors.rose400, size: 32),
      ),
    );
  }
}

class _ConditionBadge extends StatelessWidget {
  final ListingCondition condition;

  const _ConditionBadge({required this.condition});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    Color badgeColor;
    
    switch (condition) {
      case ListingCondition.new_:
        badgeColor = colors.rose600;
        break;
      case ListingCondition.likeNew:
        badgeColor = colors.rose500;
        break;
      case ListingCondition.good:
        badgeColor = colors.rose400;
        break;
      case ListingCondition.fair:
        badgeColor = colors.rose700;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        condition.label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
