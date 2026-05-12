import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:saferent/features/favorites/domain/entities/favorite_entity.dart';
import 'package:saferent/features/listings/data/models/listing_model.dart';

part 'favorite_model.freezed.dart';
part 'favorite_model.g.dart';

@freezed
abstract class FavoriteModel with _$FavoriteModel {
  const FavoriteModel._();

  const factory FavoriteModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'listing_id') required String listingId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'listings') ListingModel? listing,
  }) = _FavoriteModel;

  factory FavoriteModel.fromJson(Map<String, dynamic> json) => _$FavoriteModelFromJson(json);

  factory FavoriteModel.fromSupabase(Map<String, dynamic> json) {
    ListingModel? listing;
    if (json['listings'] != null) {
      final l = json['listings'];
      listing = l is List ? (l.isNotEmpty ? ListingModel.fromSupabase(l.first) : null) : ListingModel.fromSupabase(l);
    }
    
    // We modify the json to pass to the generated fromJson, but since fromJson 
    // expects a primitive, it might be better to just use copyWith on the standard parsed model.
    // Wait, if listing is in json, fromJson might fail if it tries to parse ListingModel from it
    // if the JSON structure doesn't exactly match.
    // Let's just create it directly or modify the json map.
    // Actually, we can use the generated fromJson, and then copyWith.
    return FavoriteModel.fromJson(json).copyWith(
      listing: listing,
    );
  }

  FavoriteEntity toEntity() {
    return FavoriteEntity(
      id: id,
      userId: userId,
      listingId: listingId,
      createdAt: createdAt,
      listing: listing?.toEntity(),
    );
  }
}
