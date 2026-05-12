import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/listing_image_entity.dart';

part 'listing_image_model.freezed.dart';
part 'listing_image_model.g.dart';

@freezed
abstract class ListingImageModel with _$ListingImageModel {
  const ListingImageModel._();

  const factory ListingImageModel({
    required String id,
    @JsonKey(name: 'listing_id') required String listingId,
    required String url,
    @JsonKey(name: 'is_primary') @Default(false) bool isPrimary,
    @JsonKey(name: 'sort_order') @Default(0) int sortOrder,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _ListingImageModel;

  factory ListingImageModel.fromJson(Map<String, dynamic> json) => _$ListingImageModelFromJson(json);

  ListingImageEntity toEntity() {
    return ListingImageEntity(
      id: id,
      listingId: listingId,
      url: url,
      isPrimary: isPrimary,
      sortOrder: sortOrder,
      createdAt: createdAt,
    );
  }
}
