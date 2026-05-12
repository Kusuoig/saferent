import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:saferent/core/errors/failures.dart';
import '../../domain/repositories/review_repository.dart';
import '../models/review_model.dart';

abstract class ReviewRemoteDataSource {
  Future<ReviewModel> leaveReview(LeaveReviewParams params);
  Future<List<ReviewModel>> getReviewsForUser(String userId);
}

class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  final SupabaseClient supabase;

  ReviewRemoteDataSourceImpl({required this.supabase});

  @override
  Future<ReviewModel> leaveReview(LeaveReviewParams params) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final data = {
        'rental_id': params.rentalId,
        'reviewer_id': userId,
        'reviewee_id': params.revieweeId,
        'rating': params.rating,
        'comment': params.comment,
      };

      final response = await supabase.from('reviews').insert(data).select().single();
      return ReviewModel.fromSupabase(response);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<List<ReviewModel>> getReviewsForUser(String userId) async {
    try {
      final response = await supabase
          .from('reviews')
          .select('*, reviewer:profiles!reviewer_id(*), rentals(*)')
          .eq('reviewee_id', userId)
          .order('created_at', ascending: false);

      return (response as List).map((e) => ReviewModel.fromSupabase(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }
}
