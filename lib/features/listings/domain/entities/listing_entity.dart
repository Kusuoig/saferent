import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:saferent/features/auth/domain/entities/user_entity.dart';
import 'category_entity.dart';
import 'listing_image_entity.dart';

part 'listing_entity.freezed.dart';

enum ListingCondition {
  new_,
  likeNew,
  good,
  fair
}

extension ListingConditionX on ListingCondition {
  String get label {
    switch (this) {
      case ListingCondition.new_:
        return 'Nuevo';
      case ListingCondition.likeNew:
        return 'Como nuevo';
      case ListingCondition.good:
        return 'Bueno';
      case ListingCondition.fair:
        return 'Regular';
    }
  }
}

@freezed
abstract class ListingEntity with _$ListingEntity {
  const factory ListingEntity({
    required String id,
    required String ownerId,
    required String categoryId,
    required String title,
    required String description,
    required ListingCondition condition,
    required double dailyPrice,
    double? weeklyPrice,
    required double depositAmount,
    required String locationCity,
    required String locationState,
    double? latitude,
    double? longitude,
    @Default(true) bool isAvailable,
    @Default(true) bool isActive,
    @Default(0) int viewsCount,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<ListingImageEntity>? images,
    UserEntity? owner,
    CategoryEntity? category,
  }) = _ListingEntity;
}
