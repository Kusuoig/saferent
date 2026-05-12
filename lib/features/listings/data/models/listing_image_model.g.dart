// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListingImageModel _$ListingImageModelFromJson(Map<String, dynamic> json) =>
    _ListingImageModel(
      id: json['id'] as String,
      listingId: json['listing_id'] as String,
      url: json['url'] as String,
      isPrimary: json['is_primary'] as bool? ?? false,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ListingImageModelToJson(_ListingImageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listing_id': instance.listingId,
      'url': instance.url,
      'is_primary': instance.isPrimary,
      'sort_order': instance.sortOrder,
      'created_at': instance.createdAt?.toIso8601String(),
    };
