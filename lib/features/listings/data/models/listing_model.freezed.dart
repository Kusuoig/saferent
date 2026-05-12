// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListingModel {

 String get id;@JsonKey(name: 'owner_id') String get ownerId;@JsonKey(name: 'category_id') String get categoryId; String get title; String get description; String get condition;@JsonKey(name: 'daily_price') double get dailyPrice;@JsonKey(name: 'weekly_price') double? get weeklyPrice;@JsonKey(name: 'deposit_amount') double get depositAmount;@JsonKey(name: 'location_city') String get locationCity;@JsonKey(name: 'location_state') String get locationState; double? get latitude; double? get longitude;@JsonKey(name: 'is_available') bool get isAvailable;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'views_count') int get viewsCount;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;// Nested relations from Supabase
@JsonKey(name: 'listing_images') List<ListingImageModel>? get images;@JsonKey(name: 'profiles') UserModel? get owner;@JsonKey(name: 'categories') CategoryModel? get category;
/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingModelCopyWith<ListingModel> get copyWith => _$ListingModelCopyWithImpl<ListingModel>(this as ListingModel, _$identity);

  /// Serializes this ListingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.dailyPrice, dailyPrice) || other.dailyPrice == dailyPrice)&&(identical(other.weeklyPrice, weeklyPrice) || other.weeklyPrice == weeklyPrice)&&(identical(other.depositAmount, depositAmount) || other.depositAmount == depositAmount)&&(identical(other.locationCity, locationCity) || other.locationCity == locationCity)&&(identical(other.locationState, locationState) || other.locationState == locationState)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,ownerId,categoryId,title,description,condition,dailyPrice,weeklyPrice,depositAmount,locationCity,locationState,latitude,longitude,isAvailable,isActive,viewsCount,createdAt,updatedAt,const DeepCollectionEquality().hash(images),owner,category]);

@override
String toString() {
  return 'ListingModel(id: $id, ownerId: $ownerId, categoryId: $categoryId, title: $title, description: $description, condition: $condition, dailyPrice: $dailyPrice, weeklyPrice: $weeklyPrice, depositAmount: $depositAmount, locationCity: $locationCity, locationState: $locationState, latitude: $latitude, longitude: $longitude, isAvailable: $isAvailable, isActive: $isActive, viewsCount: $viewsCount, createdAt: $createdAt, updatedAt: $updatedAt, images: $images, owner: $owner, category: $category)';
}


}

/// @nodoc
abstract mixin class $ListingModelCopyWith<$Res>  {
  factory $ListingModelCopyWith(ListingModel value, $Res Function(ListingModel) _then) = _$ListingModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'owner_id') String ownerId,@JsonKey(name: 'category_id') String categoryId, String title, String description, String condition,@JsonKey(name: 'daily_price') double dailyPrice,@JsonKey(name: 'weekly_price') double? weeklyPrice,@JsonKey(name: 'deposit_amount') double depositAmount,@JsonKey(name: 'location_city') String locationCity,@JsonKey(name: 'location_state') String locationState, double? latitude, double? longitude,@JsonKey(name: 'is_available') bool isAvailable,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'views_count') int viewsCount,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'listing_images') List<ListingImageModel>? images,@JsonKey(name: 'profiles') UserModel? owner,@JsonKey(name: 'categories') CategoryModel? category
});


$UserModelCopyWith<$Res>? get owner;$CategoryModelCopyWith<$Res>? get category;

}
/// @nodoc
class _$ListingModelCopyWithImpl<$Res>
    implements $ListingModelCopyWith<$Res> {
  _$ListingModelCopyWithImpl(this._self, this._then);

  final ListingModel _self;
  final $Res Function(ListingModel) _then;

/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerId = null,Object? categoryId = null,Object? title = null,Object? description = null,Object? condition = null,Object? dailyPrice = null,Object? weeklyPrice = freezed,Object? depositAmount = null,Object? locationCity = null,Object? locationState = null,Object? latitude = freezed,Object? longitude = freezed,Object? isAvailable = null,Object? isActive = null,Object? viewsCount = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? images = freezed,Object? owner = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,dailyPrice: null == dailyPrice ? _self.dailyPrice : dailyPrice // ignore: cast_nullable_to_non_nullable
as double,weeklyPrice: freezed == weeklyPrice ? _self.weeklyPrice : weeklyPrice // ignore: cast_nullable_to_non_nullable
as double?,depositAmount: null == depositAmount ? _self.depositAmount : depositAmount // ignore: cast_nullable_to_non_nullable
as double,locationCity: null == locationCity ? _self.locationCity : locationCity // ignore: cast_nullable_to_non_nullable
as String,locationState: null == locationState ? _self.locationState : locationState // ignore: cast_nullable_to_non_nullable
as String,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,viewsCount: null == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,images: freezed == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<ListingImageModel>?,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserModel?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryModel?,
  ));
}
/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryModelCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryModelCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListingModel].
extension ListingModelPatterns on ListingModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingModel value)  $default,){
final _that = this;
switch (_that) {
case _ListingModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingModel value)?  $default,){
final _that = this;
switch (_that) {
case _ListingModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'owner_id')  String ownerId, @JsonKey(name: 'category_id')  String categoryId,  String title,  String description,  String condition, @JsonKey(name: 'daily_price')  double dailyPrice, @JsonKey(name: 'weekly_price')  double? weeklyPrice, @JsonKey(name: 'deposit_amount')  double depositAmount, @JsonKey(name: 'location_city')  String locationCity, @JsonKey(name: 'location_state')  String locationState,  double? latitude,  double? longitude, @JsonKey(name: 'is_available')  bool isAvailable, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'views_count')  int viewsCount, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'listing_images')  List<ListingImageModel>? images, @JsonKey(name: 'profiles')  UserModel? owner, @JsonKey(name: 'categories')  CategoryModel? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingModel() when $default != null:
return $default(_that.id,_that.ownerId,_that.categoryId,_that.title,_that.description,_that.condition,_that.dailyPrice,_that.weeklyPrice,_that.depositAmount,_that.locationCity,_that.locationState,_that.latitude,_that.longitude,_that.isAvailable,_that.isActive,_that.viewsCount,_that.createdAt,_that.updatedAt,_that.images,_that.owner,_that.category);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'owner_id')  String ownerId, @JsonKey(name: 'category_id')  String categoryId,  String title,  String description,  String condition, @JsonKey(name: 'daily_price')  double dailyPrice, @JsonKey(name: 'weekly_price')  double? weeklyPrice, @JsonKey(name: 'deposit_amount')  double depositAmount, @JsonKey(name: 'location_city')  String locationCity, @JsonKey(name: 'location_state')  String locationState,  double? latitude,  double? longitude, @JsonKey(name: 'is_available')  bool isAvailable, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'views_count')  int viewsCount, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'listing_images')  List<ListingImageModel>? images, @JsonKey(name: 'profiles')  UserModel? owner, @JsonKey(name: 'categories')  CategoryModel? category)  $default,) {final _that = this;
switch (_that) {
case _ListingModel():
return $default(_that.id,_that.ownerId,_that.categoryId,_that.title,_that.description,_that.condition,_that.dailyPrice,_that.weeklyPrice,_that.depositAmount,_that.locationCity,_that.locationState,_that.latitude,_that.longitude,_that.isAvailable,_that.isActive,_that.viewsCount,_that.createdAt,_that.updatedAt,_that.images,_that.owner,_that.category);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'owner_id')  String ownerId, @JsonKey(name: 'category_id')  String categoryId,  String title,  String description,  String condition, @JsonKey(name: 'daily_price')  double dailyPrice, @JsonKey(name: 'weekly_price')  double? weeklyPrice, @JsonKey(name: 'deposit_amount')  double depositAmount, @JsonKey(name: 'location_city')  String locationCity, @JsonKey(name: 'location_state')  String locationState,  double? latitude,  double? longitude, @JsonKey(name: 'is_available')  bool isAvailable, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'views_count')  int viewsCount, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'listing_images')  List<ListingImageModel>? images, @JsonKey(name: 'profiles')  UserModel? owner, @JsonKey(name: 'categories')  CategoryModel? category)?  $default,) {final _that = this;
switch (_that) {
case _ListingModel() when $default != null:
return $default(_that.id,_that.ownerId,_that.categoryId,_that.title,_that.description,_that.condition,_that.dailyPrice,_that.weeklyPrice,_that.depositAmount,_that.locationCity,_that.locationState,_that.latitude,_that.longitude,_that.isAvailable,_that.isActive,_that.viewsCount,_that.createdAt,_that.updatedAt,_that.images,_that.owner,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListingModel extends ListingModel {
  const _ListingModel({required this.id, @JsonKey(name: 'owner_id') required this.ownerId, @JsonKey(name: 'category_id') required this.categoryId, required this.title, required this.description, required this.condition, @JsonKey(name: 'daily_price') required this.dailyPrice, @JsonKey(name: 'weekly_price') this.weeklyPrice, @JsonKey(name: 'deposit_amount') required this.depositAmount, @JsonKey(name: 'location_city') required this.locationCity, @JsonKey(name: 'location_state') required this.locationState, this.latitude, this.longitude, @JsonKey(name: 'is_available') this.isAvailable = true, @JsonKey(name: 'is_active') this.isActive = true, @JsonKey(name: 'views_count') this.viewsCount = 0, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, @JsonKey(name: 'listing_images') final  List<ListingImageModel>? images, @JsonKey(name: 'profiles') this.owner, @JsonKey(name: 'categories') this.category}): _images = images,super._();
  factory _ListingModel.fromJson(Map<String, dynamic> json) => _$ListingModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'owner_id') final  String ownerId;
@override@JsonKey(name: 'category_id') final  String categoryId;
@override final  String title;
@override final  String description;
@override final  String condition;
@override@JsonKey(name: 'daily_price') final  double dailyPrice;
@override@JsonKey(name: 'weekly_price') final  double? weeklyPrice;
@override@JsonKey(name: 'deposit_amount') final  double depositAmount;
@override@JsonKey(name: 'location_city') final  String locationCity;
@override@JsonKey(name: 'location_state') final  String locationState;
@override final  double? latitude;
@override final  double? longitude;
@override@JsonKey(name: 'is_available') final  bool isAvailable;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'views_count') final  int viewsCount;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;
// Nested relations from Supabase
 final  List<ListingImageModel>? _images;
// Nested relations from Supabase
@override@JsonKey(name: 'listing_images') List<ListingImageModel>? get images {
  final value = _images;
  if (value == null) return null;
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'profiles') final  UserModel? owner;
@override@JsonKey(name: 'categories') final  CategoryModel? category;

/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingModelCopyWith<_ListingModel> get copyWith => __$ListingModelCopyWithImpl<_ListingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListingModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.dailyPrice, dailyPrice) || other.dailyPrice == dailyPrice)&&(identical(other.weeklyPrice, weeklyPrice) || other.weeklyPrice == weeklyPrice)&&(identical(other.depositAmount, depositAmount) || other.depositAmount == depositAmount)&&(identical(other.locationCity, locationCity) || other.locationCity == locationCity)&&(identical(other.locationState, locationState) || other.locationState == locationState)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,ownerId,categoryId,title,description,condition,dailyPrice,weeklyPrice,depositAmount,locationCity,locationState,latitude,longitude,isAvailable,isActive,viewsCount,createdAt,updatedAt,const DeepCollectionEquality().hash(_images),owner,category]);

@override
String toString() {
  return 'ListingModel(id: $id, ownerId: $ownerId, categoryId: $categoryId, title: $title, description: $description, condition: $condition, dailyPrice: $dailyPrice, weeklyPrice: $weeklyPrice, depositAmount: $depositAmount, locationCity: $locationCity, locationState: $locationState, latitude: $latitude, longitude: $longitude, isAvailable: $isAvailable, isActive: $isActive, viewsCount: $viewsCount, createdAt: $createdAt, updatedAt: $updatedAt, images: $images, owner: $owner, category: $category)';
}


}

/// @nodoc
abstract mixin class _$ListingModelCopyWith<$Res> implements $ListingModelCopyWith<$Res> {
  factory _$ListingModelCopyWith(_ListingModel value, $Res Function(_ListingModel) _then) = __$ListingModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'owner_id') String ownerId,@JsonKey(name: 'category_id') String categoryId, String title, String description, String condition,@JsonKey(name: 'daily_price') double dailyPrice,@JsonKey(name: 'weekly_price') double? weeklyPrice,@JsonKey(name: 'deposit_amount') double depositAmount,@JsonKey(name: 'location_city') String locationCity,@JsonKey(name: 'location_state') String locationState, double? latitude, double? longitude,@JsonKey(name: 'is_available') bool isAvailable,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'views_count') int viewsCount,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'listing_images') List<ListingImageModel>? images,@JsonKey(name: 'profiles') UserModel? owner,@JsonKey(name: 'categories') CategoryModel? category
});


@override $UserModelCopyWith<$Res>? get owner;@override $CategoryModelCopyWith<$Res>? get category;

}
/// @nodoc
class __$ListingModelCopyWithImpl<$Res>
    implements _$ListingModelCopyWith<$Res> {
  __$ListingModelCopyWithImpl(this._self, this._then);

  final _ListingModel _self;
  final $Res Function(_ListingModel) _then;

/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerId = null,Object? categoryId = null,Object? title = null,Object? description = null,Object? condition = null,Object? dailyPrice = null,Object? weeklyPrice = freezed,Object? depositAmount = null,Object? locationCity = null,Object? locationState = null,Object? latitude = freezed,Object? longitude = freezed,Object? isAvailable = null,Object? isActive = null,Object? viewsCount = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? images = freezed,Object? owner = freezed,Object? category = freezed,}) {
  return _then(_ListingModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,dailyPrice: null == dailyPrice ? _self.dailyPrice : dailyPrice // ignore: cast_nullable_to_non_nullable
as double,weeklyPrice: freezed == weeklyPrice ? _self.weeklyPrice : weeklyPrice // ignore: cast_nullable_to_non_nullable
as double?,depositAmount: null == depositAmount ? _self.depositAmount : depositAmount // ignore: cast_nullable_to_non_nullable
as double,locationCity: null == locationCity ? _self.locationCity : locationCity // ignore: cast_nullable_to_non_nullable
as String,locationState: null == locationState ? _self.locationState : locationState // ignore: cast_nullable_to_non_nullable
as String,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,viewsCount: null == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,images: freezed == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<ListingImageModel>?,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserModel?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryModel?,
  ));
}

/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}/// Create a copy of ListingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryModelCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryModelCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

// dart format on
