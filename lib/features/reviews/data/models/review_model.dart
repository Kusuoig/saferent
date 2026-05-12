import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:saferent/features/auth/data/models/user_model.dart';
import 'package:saferent/features/rentals/data/models/rental_model.dart';
import '../../domain/entities/review_entity.dart';

part 'review_model.freezed.dart';
part 'review_model.g.dart';

@freezed
abstract class ReviewModel with _$ReviewModel {
  const ReviewModel._();

  const factory ReviewModel({
    required String id,
    @JsonKey(name: 'rental_id') required String rentalId,
    @JsonKey(name: 'reviewer_id') required String reviewerId,
    @JsonKey(name: 'reviewee_id') required String revieweeId,
    required int rating,
    String? comment,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'reviewer') UserModel? reviewer,
    @JsonKey(name: 'rentals') RentalModel? rental,
  }) = _ReviewModel;

  factory ReviewModel.fromJson(Map<String, dynamic> json) => _$ReviewModelFromJson(json);

  factory ReviewModel.fromSupabase(Map<String, dynamic> json) {
    UserModel? reviewer;
    if (json['reviewer'] != null) {
      final r = json['reviewer'];
      reviewer = r is List ? (r.isNotEmpty ? UserModel.fromJson(r.first) : null) : UserModel.fromJson(r);
    }
    
    RentalModel? rental;
    if (json['rentals'] != null) {
      final rnt = json['rentals'];
      rental = rnt is List ? (rnt.isNotEmpty ? RentalModel.fromSupabase(rnt.first) : null) : RentalModel.fromSupabase(rnt);
    }

    return ReviewModel.fromJson(json).copyWith(
      reviewer: reviewer,
      rental: rental,
    );
  }

  ReviewEntity toEntity() => ReviewEntity(
    id: id,
    rentalId: rentalId,
    reviewerId: reviewerId,
    revieweeId: revieweeId,
    rating: rating,
    comment: comment,
    createdAt: createdAt,
    reviewer: reviewer?.toEntity(),
    rental: rental?.toEntity(),
  );
}
