import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:saferent/features/auth/data/models/user_model.dart';
import '../../domain/entities/listing_entity.dart';
import 'category_model.dart';
import 'listing_image_model.dart';

part 'listing_model.freezed.dart';
part 'listing_model.g.dart';

@freezed
abstract class ListingModel with _$ListingModel {
  const ListingModel._();

  const factory ListingModel({
    required String id,
    @JsonKey(name: 'owner_id') required String ownerId,
    @JsonKey(name: 'category_id') required String categoryId,
    required String title,
    required String description,
    required String condition,
    @JsonKey(name: 'daily_price') required double dailyPrice,
    @JsonKey(name: 'weekly_price') double? weeklyPrice,
    @JsonKey(name: 'deposit_amount') required double depositAmount,
    @JsonKey(name: 'location_city') required String locationCity,
    @JsonKey(name: 'location_state') required String locationState,
    double? latitude,
    double? longitude,
    @JsonKey(name: 'is_available') @Default(true) bool isAvailable,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'views_count') @Default(0) int viewsCount,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    
    // Nested relations from Supabase
    @JsonKey(name: 'listing_images') List<ListingImageModel>? images,
    @JsonKey(name: 'profiles') UserModel? owner,
    @JsonKey(name: 'categories') CategoryModel? category,
  }) = _ListingModel;

  factory ListingModel.fromJson(Map<String, dynamic> json) => _$ListingModelFromJson(json);

  factory ListingModel.fromSupabase(Map<String, dynamic> json) {
    // Handle nested joins where Supabase returns lists for relations sometimes depending on the join
    UserModel? owner;
    if (json['profiles'] != null) {
      final p = json['profiles'];
      owner = p is List ? (p.isNotEmpty ? UserModel.fromJson(p.first) : null) : UserModel.fromJson(p);
    }
    
    CategoryModel? category;
    if (json['categories'] != null) {
      final c = json['categories'];
      category = c is List ? (c.isNotEmpty ? CategoryModel.fromJson(c.first) : null) : CategoryModel.fromJson(c);
    }

    return ListingModel.fromJson(json).copyWith(
      owner: owner,
      category: category,
    );
  }

  ListingCondition _parseCondition(String cond) {
    switch (cond) {
      case 'new': return ListingCondition.new_;
      case 'like_new': return ListingCondition.likeNew;
      case 'good': return ListingCondition.good;
      case 'fair': return ListingCondition.fair;
      default: return ListingCondition.good;
    }
  }

  ListingEntity toEntity() {
    return ListingEntity(
      id: id,
      ownerId: ownerId,
      categoryId: categoryId,
      title: title,
      description: description,
      condition: _parseCondition(condition),
      dailyPrice: dailyPrice,
      weeklyPrice: weeklyPrice,
      depositAmount: depositAmount,
      locationCity: locationCity,
      locationState: locationState,
      latitude: latitude,
      longitude: longitude,
      isAvailable: isAvailable,
      isActive: isActive,
      viewsCount: viewsCount,
      createdAt: createdAt,
      updatedAt: updatedAt,
      images: images?.map((e) => e.toEntity()).toList(),
      owner: owner?.toEntity(),
      category: category?.toEntity(),
    );
  }
}
