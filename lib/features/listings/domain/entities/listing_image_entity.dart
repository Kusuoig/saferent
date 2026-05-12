import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_image_entity.freezed.dart';

@freezed
abstract class ListingImageEntity with _$ListingImageEntity {
  const factory ListingImageEntity({
    required String id,
    required String listingId,
    required String url,
    @Default(false) bool isPrimary,
    @Default(0) int sortOrder,
    DateTime? createdAt,
  }) = _ListingImageEntity;
}
