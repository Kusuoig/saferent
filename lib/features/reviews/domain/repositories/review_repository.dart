import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/review_entity.dart';

class LeaveReviewParams {
  final String rentalId;
  final String revieweeId;
  final int rating;
  final String? comment;

  LeaveReviewParams({
    required this.rentalId,
    required this.revieweeId,
    required this.rating,
    this.comment,
  });
}

abstract class ReviewRepository {
  Future<Either<AppFailure, ReviewEntity>> leaveReview(LeaveReviewParams params);
  Future<Either<AppFailure, List<ReviewEntity>>> getReviewsForUser(String userId);
}
