import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/shared/widgets/listing_card.dart';
import 'package:saferent/shared/widgets/skeleton_card.dart';
import 'package:saferent/shared/widgets/empty_state_widget.dart';
import '../providers/listings_providers.dart';

class ExplorePage extends ConsumerStatefulWidget {
  const ExplorePage({super.key});

  @override
  ConsumerState<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends ConsumerState<ExplorePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      ref.read(listingsProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final listingsState = ref.watch(listingsProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: () => ref.read(listingsProvider.notifier).refresh(),
        color: colors.darkMaroon,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              floating: true,
              pinned: true,
              backgroundColor: Colors.white,
              elevation: 0,
              title: TextField(
                readOnly: true,
                onTap: () {
                  // Would open search modal
                },
                decoration: InputDecoration(
                  hintText: '¿Qué necesitas rentar?',
                  prefixIcon: Icon(Icons.search, color: colors.textMuted),
                  filled: true,
                  fillColor: colors.rose100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                ),
              ),
              actions: [
                IconButton(
                  icon: Icon(Icons.notifications_none, color: colors.darkMaroon),
                  onPressed: () => context.push('/notifications'),
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _CategoryChip(label: 'Todos', isSelected: true),
                    _CategoryChip(label: 'Herramientas'),
                    _CategoryChip(label: 'Electrónica'),
                    _CategoryChip(label: 'Deportes'),
                    _CategoryChip(label: 'Hogar'),
                  ],
                ),
              ),
            ),
            const SliverPadding(padding: EdgeInsets.only(top: 16)),
            listingsState.when(
              data: (listings) {
                if (listings.isEmpty) {
                  return SliverFillRemaining(
                    child: EmptyStateWidget(
                      icon: Icons.inbox,
                      title: 'Sin publicaciones',
                      subtitle: 'No hay nada disponible aún. Intenta con otra categoría.',
                    ),
                  );
                }
                return SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.7,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final listing = listings[index];
                        // We would watch favorites to get real status
                        final isFavorited = false;
                        
                        return ListingCard(
                          listing: listing,
                          isFavorited: isFavorited,
                          onTap: () => context.push('/listings/${listing.id}'),
                          onFavoriteTap: () {
                            // ref.read(favoritesNotifierProvider.notifier).toggle(listing.id);
                          },
                        );
                      },
                      childCount: listings.length,
                    ),
                  ),
                );
              },
              loading: () => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.7,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => const SkeletonCard(),
                    childCount: 4,
                  ),
                ),
              ),
              error: (err, stack) => SliverFillRemaining(
                child: Center(
                  child: Text('Error: $err', style: TextStyle(color: colors.error)),
                ),
              ),
            ),
            const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: colors.darkMaroon,
        onPressed: () => context.push('/listings/create'),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _CategoryChip({required this.label, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (val) {},
        backgroundColor: colors.rose100,
        selectedColor: colors.darkMaroon,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : colors.darkMaroon,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide.none,
        ),
      ),
    );
  }
}
