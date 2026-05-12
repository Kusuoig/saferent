// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListingModel _$ListingModelFromJson(Map<String, dynamic> json) =>
    _ListingModel(
      id: json['id'] as String,
      ownerId: json['owner_id'] as String,
      categoryId: json['category_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      condition: json['condition'] as String,
      dailyPrice: (json['daily_price'] as num).toDouble(),
      weeklyPrice: (json['weekly_price'] as num?)?.toDouble(),
      depositAmount: (json['deposit_amount'] as num).toDouble(),
      locationCity: json['location_city'] as String,
      locationState: json['location_state'] as String,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      isAvailable: json['is_available'] as bool? ?? true,
      isActive: json['is_active'] as bool? ?? true,
      viewsCount: (json['views_count'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      images: (json['listing_images'] as List<dynamic>?)
          ?.map((e) => ListingImageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      owner: json['profiles'] == null
          ? null
          : UserModel.fromJson(json['profiles'] as Map<String, dynamic>),
      category: json['categories'] == null
          ? null
          : CategoryModel.fromJson(json['categories'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ListingModelToJson(_ListingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'owner_id': instance.ownerId,
      'category_id': instance.categoryId,
      'title': instance.title,
      'description': instance.description,
      'condition': instance.condition,
      'daily_price': instance.dailyPrice,
      'weekly_price': instance.weeklyPrice,
      'deposit_amount': instance.depositAmount,
      'location_city': instance.locationCity,
      'location_state': instance.locationState,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'is_available': instance.isAvailable,
      'is_active': instance.isActive,
      'views_count': instance.viewsCount,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'listing_images': instance.images,
      'profiles': instance.owner,
      'categories': instance.category,
    };
