import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:saferent/features/auth/domain/entities/user_entity.dart';
import 'package:saferent/features/rentals/domain/entities/rental_entity.dart';

part 'review_entity.freezed.dart';

@freezed
abstract class ReviewEntity with _$ReviewEntity {
  const factory ReviewEntity({
    required String id,
    required String rentalId,
    required String reviewerId,
    required String revieweeId,
    required int rating,
    String? comment,
    required DateTime createdAt,
    UserEntity? reviewer,
    RentalEntity? rental,
  }) = _ReviewEntity;
}
