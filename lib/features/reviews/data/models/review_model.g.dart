// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewModel _$ReviewModelFromJson(Map<String, dynamic> json) => _ReviewModel(
  id: json['id'] as String,
  rentalId: json['rental_id'] as String,
  reviewerId: json['reviewer_id'] as String,
  revieweeId: json['reviewee_id'] as String,
  rating: (json['rating'] as num).toInt(),
  comment: json['comment'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  reviewer: json['reviewer'] == null
      ? null
      : UserModel.fromJson(json['reviewer'] as Map<String, dynamic>),
  rental: json['rentals'] == null
      ? null
      : RentalModel.fromJson(json['rentals'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ReviewModelToJson(_ReviewModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rental_id': instance.rentalId,
      'reviewer_id': instance.reviewerId,
      'reviewee_id': instance.revieweeId,
      'rating': instance.rating,
      'comment': instance.comment,
      'created_at': instance.createdAt.toIso8601String(),
      'reviewer': instance.reviewer,
      'rentals': instance.rental,
    };
