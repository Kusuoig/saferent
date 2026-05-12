import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/shared/widgets/empty_state_widget.dart';
import 'package:saferent/shared/widgets/listing_card.dart';
import 'package:saferent/shared/widgets/skeleton_card.dart';
import '../providers/favorites_providers.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final favoritesState = ref.watch(favoritesProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Mis Favoritos'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: favoritesState.when(
        data: (favorites) {
          if (favorites.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.favorite_border,
              title: 'Sin favoritos aún',
              subtitle: 'Explora y guarda los artículos que más te gusten para encontrarlos fácilmente.',
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.7,
            ),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final listing = favorites[index].listing;
              if (listing == null) return const SizedBox(); // Should not happen with inner join
              
              return ListingCard(
                listing: listing,
                isFavorited: true, // They are all favorites in this list
                onTap: () => context.push('/listings/${listing.id}'),
                onFavoriteTap: () {
                  ref.read(favoritesProvider.notifier).toggle(listing.id);
                },
              );
            },
          );
        },
        loading: () => GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.7,
          ),
          itemCount: 6,
          itemBuilder: (context, index) => const SkeletonCard(),
        ),
        error: (err, stack) => Center(
          child: Text('Error: $err', style: TextStyle(color: colors.error)),
        ),
      ),
    );
  }
}
