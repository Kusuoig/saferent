import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:saferent/features/listings/domain/entities/listing_entity.dart';

part 'favorite_entity.freezed.dart';

@freezed
abstract class FavoriteEntity with _$FavoriteEntity {
  const factory FavoriteEntity({
    required String id,
    required String userId,
    required String listingId,
    required DateTime createdAt,
    ListingEntity? listing,
  }) = _FavoriteEntity;
}
