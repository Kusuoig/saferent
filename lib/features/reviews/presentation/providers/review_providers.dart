import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/repositories/review_repository.dart';
import '../../data/datasources/review_remote_datasource.dart';
import '../../data/repositories/review_repository_impl.dart';

part 'review_providers.g.dart';

@riverpod
ReviewRepository reviewRepository(Ref ref) {
  final supabase = Supabase.instance.client;
  final remoteDataSource = ReviewRemoteDataSourceImpl(supabase: supabase);
  return ReviewRepositoryImpl(remoteDataSource: remoteDataSource);
}

@riverpod
Future<List<ReviewEntity>> userReviews(Ref ref, String userId) async {
  final repository = ref.read(reviewRepositoryProvider);
  final result = await repository.getReviewsForUser(userId);
  return result.fold(
    (failure) => throw Exception(failure.message),
    (reviews) => reviews,
  );
}

@riverpod
class LeaveReviewNotifier extends _$LeaveReviewNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> submit(LeaveReviewParams params) async {
    state = const AsyncValue.loading();
    final repository = ref.read(reviewRepositoryProvider);
    final result = await repository.leaveReview(params);
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) {
        ref.invalidate(userReviewsProvider(params.revieweeId));
        return const AsyncValue.data(null);
      },
    );
  }
}
