// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rental_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RentalModel _$RentalModelFromJson(Map<String, dynamic> json) => _RentalModel(
  id: json['id'] as String,
  listingId: json['listing_id'] as String,
  renterId: json['renter_id'] as String,
  ownerId: json['owner_id'] as String,
  startDate: DateTime.parse(json['start_date'] as String),
  endDate: DateTime.parse(json['end_date'] as String),
  totalAmount: (json['total_amount'] as num).toDouble(),
  status: json['status'] as String,
  stripePaymentIntentId: json['stripe_payment_intent_id'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  listing: json['listings'] == null
      ? null
      : ListingModel.fromJson(json['listings'] as Map<String, dynamic>),
  renter: json['renter'] == null
      ? null
      : UserModel.fromJson(json['renter'] as Map<String, dynamic>),
  owner: json['owner'] == null
      ? null
      : UserModel.fromJson(json['owner'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RentalModelToJson(_RentalModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listing_id': instance.listingId,
      'renter_id': instance.renterId,
      'owner_id': instance.ownerId,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'total_amount': instance.totalAmount,
      'status': instance.status,
      'stripe_payment_intent_id': instance.stripePaymentIntentId,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'listings': instance.listing,
      'renter': instance.renter,
      'owner': instance.owner,
    };
