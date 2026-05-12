import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:saferent/core/theme/saferent_colors.dart';
import 'package:saferent/shared/widgets/star_rating_widget.dart';
import 'package:saferent/features/rentals/presentation/providers/rentals_providers.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/repositories/review_repository.dart';
import '../providers/review_providers.dart';

class LeaveReviewPage extends ConsumerStatefulWidget {
  final String rentalId;

  const LeaveReviewPage({super.key, required this.rentalId});

  @override
  ConsumerState<LeaveReviewPage> createState() => _LeaveReviewPageState();
}

class _LeaveReviewPageState extends ConsumerState<LeaveReviewPage> {
  int _rating = 0;
  final _commentController = TextEditingController();

  Future<void> _submitReview(String revieweeId) async {
    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, selecciona una calificación.')),
      );
      return;
    }

    final params = LeaveReviewParams(
      rentalId: widget.rentalId,
      revieweeId: revieweeId,
      rating: _rating,
      comment: _commentController.text.trim().isEmpty ? null : _commentController.text.trim(),
    );

    await ref.read(leaveReviewProvider.notifier).submit(params);
    
    if (!mounted) return;
    
    final state = ref.read(leaveReviewProvider);
    if (!state.hasError) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Reseña enviada con éxito!')),
      );
      context.pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${state.error}')),
      );
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<SafeRentColors>()!;
    final rentalAsync = ref.watch(rentalDetailProvider(widget.rentalId));
    final submitState = ref.watch(leaveReviewProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Dejar Reseña'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: rentalAsync.when(
        data: (rental) {
          final currentUserId = Supabase.instance.client.auth.currentUser?.id;
          final isOwner = currentUserId == rental.ownerId;
          final revieweeUser = isOwner ? rental.renter : rental.owner;
          
          if (revieweeUser == null) {
            return const Center(child: Text('Error al cargar el usuario.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 24),
                Text(
                  '¿Cómo fue tu experiencia con ${revieweeUser.fullName}?',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                StarRatingWidget.input(
                  _rating,
                  (val) => setState(() => _rating = val),
                ),
                const SizedBox(height: 48),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Comentario (opcional)', style: TextStyle(fontWeight: FontWeight.bold, color: colors.darkMaroon)),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _commentController,
                  maxLines: 5,
                  maxLength: 500,
                  decoration: InputDecoration(
                    hintText: 'Cuéntanos más sobre tu experiencia...',
                    filled: true,
                    fillColor: colors.rose100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: submitState.isLoading ? null : () => _submitReview(revieweeUser.id),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.darkMaroon,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: submitState.isLoading 
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text('Enviar reseña'),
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
