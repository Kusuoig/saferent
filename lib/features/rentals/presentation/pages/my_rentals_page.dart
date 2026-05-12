import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/shared/widgets/empty_state_widget.dart';
import 'package:saferent/shared/widgets/skeleton_card.dart';
import '../../domain/entities/rental_entity.dart';
import '../providers/rentals_providers.dart';

class MyRentalsPage extends ConsumerStatefulWidget {
  const MyRentalsPage({super.key});

  @override
  ConsumerState<MyRentalsPage> createState() => _MyRentalsPageState();
}

class _MyRentalsPageState extends ConsumerState<MyRentalsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Mis Rentas'),
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: colors.darkMaroon,
          unselectedLabelColor: colors.textMuted,
          indicatorColor: colors.darkMaroon,
          tabs: const [
            Tab(text: 'Como arrendatario'),
            Tab(text: 'Como arrendador'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _RentalsList(provider: myRentalsProvider),
          _RentalsList(provider: myListingRentalsProvider),
        ],
      ),
    );
  }
}

class _RentalsList extends ConsumerWidget {
  final dynamic provider;

  const _RentalsList({required this.provider});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final AsyncValue<List<RentalEntity>> rentalsState = ref.watch(provider);

    return rentalsState.when(
      data: (rentals) {
        if (rentals.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.receipt_long_outlined,
            title: 'Sin rentas',
            subtitle: 'No tienes ninguna renta en esta sección.',
          );
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: rentals.length,
          itemBuilder: (context, index) {
            final rental = rentals[index];
            final listing = rental.listing;
            final image = listing?.images?.isNotEmpty == true ? listing!.images!.first.url : null;
            
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              color: colors.rose100,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: InkWell(
                onTap: () => context.push('/rentals/${rental.id}'),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: colors.rose200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: image != null
                            ? CachedNetworkImage(imageUrl: image, fit: BoxFit.cover)
                            : Icon(Icons.inventory_2_outlined, color: colors.rose400),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              listing?.title ?? 'Artículo',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${rental.startDate.day}/${rental.startDate.month} - ${rental.endDate.day}/${rental.endDate.month}',
                              style: TextStyle(color: colors.textMuted, fontSize: 12),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '\$${rental.totalAmount.toStringAsFixed(2)} MXN',
                              style: TextStyle(color: colors.darkMaroon, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: rental.status.color,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          rental.status.label,
                          style: TextStyle(
                            color: rental.status == RentalStatus.cancelled ? colors.rose700 : Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
      loading: () => ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 3,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SizedBox(height: 100, child: const SkeletonCard()),
        ),
      ),
      error: (err, stack) => Center(child: Text('Error: $err', style: TextStyle(color: colors.error))),
    );
  }
}
