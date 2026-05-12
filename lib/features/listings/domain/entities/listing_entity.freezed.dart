// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingEntity {

 String get id; String get ownerId; String get categoryId; String get title; String get description; ListingCondition get condition; double get dailyPrice; double? get weeklyPrice; double get depositAmount; String get locationCity; String get locationState; double? get latitude; double? get longitude; bool get isAvailable; bool get isActive; int get viewsCount; DateTime? get createdAt; DateTime? get updatedAt; List<ListingImageEntity>? get images; UserEntity? get owner; CategoryEntity? get category;
/// Create a copy of ListingEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingEntityCopyWith<ListingEntity> get copyWith => _$ListingEntityCopyWithImpl<ListingEntity>(this as ListingEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.dailyPrice, dailyPrice) || other.dailyPrice == dailyPrice)&&(identical(other.weeklyPrice, weeklyPrice) || other.weeklyPrice == weeklyPrice)&&(identical(other.depositAmount, depositAmount) || other.depositAmount == depositAmount)&&(identical(other.locationCity, locationCity) || other.locationCity == locationCity)&&(identical(other.locationState, locationState) || other.locationState == locationState)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,ownerId,categoryId,title,description,condition,dailyPrice,weeklyPrice,depositAmount,locationCity,locationState,latitude,longitude,isAvailable,isActive,viewsCount,createdAt,updatedAt,const DeepCollectionEquality().hash(images),owner,category]);

@override
String toString() {
  return 'ListingEntity(id: $id, ownerId: $ownerId, categoryId: $categoryId, title: $title, description: $description, condition: $condition, dailyPrice: $dailyPrice, weeklyPrice: $weeklyPrice, depositAmount: $depositAmount, locationCity: $locationCity, locationState: $locationState, latitude: $latitude, longitude: $longitude, isAvailable: $isAvailable, isActive: $isActive, viewsCount: $viewsCount, createdAt: $createdAt, updatedAt: $updatedAt, images: $images, owner: $owner, category: $category)';
}


}

/// @nodoc
abstract mixin class $ListingEntityCopyWith<$Res>  {
  factory $ListingEntityCopyWith(ListingEntity value, $Res Function(ListingEntity) _then) = _$ListingEntityCopyWithImpl;
@useResult
$Res call({
 String id, String ownerId, String categoryId, String title, String description, ListingCondition condition, double dailyPrice, double? weeklyPrice, double depositAmount, String locationCity, String locationState, double? latitude, double? longitude, bool isAvailable, bool isActive, int viewsCount, DateTime? createdAt, DateTime? updatedAt, List<ListingImageEntity>? images, UserEntity? owner, CategoryEntity? category
});


$UserEntityCopyWith<$Res>? get owner;$CategoryEntityCopyWith<$Res>? get category;

}
/// @nodoc
class _$ListingEntityCopyWithImpl<$Res>
    implements $ListingEntityCopyWith<$Res> {
  _$ListingEntityCopyWithImpl(this._self, this._then);

  final ListingEntity _self;
  final $Res Function(ListingEntity) _then;

/// Create a copy of ListingEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerId = null,Object? categoryId = null,Object? title = null,Object? description = null,Object? condition = null,Object? dailyPrice = null,Object? weeklyPrice = freezed,Object? depositAmount = null,Object? locationCity = null,Object? locationState = null,Object? latitude = freezed,Object? longitude = freezed,Object? isAvailable = null,Object? isActive = null,Object? viewsCount = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? images = freezed,Object? owner = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as ListingCondition,dailyPrice: null == dailyPrice ? _self.dailyPrice : dailyPrice // ignore: cast_nullable_to_non_nullable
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
as List<ListingImageEntity>?,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserEntity?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity?,
  ));
}
/// Create a copy of ListingEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}/// Create a copy of ListingEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryEntityCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryEntityCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListingEntity].
extension ListingEntityPatterns on ListingEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingEntity value)  $default,){
final _that = this;
switch (_that) {
case _ListingEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ListingEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String ownerId,  String categoryId,  String title,  String description,  ListingCondition condition,  double dailyPrice,  double? weeklyPrice,  double depositAmount,  String locationCity,  String locationState,  double? latitude,  double? longitude,  bool isAvailable,  bool isActive,  int viewsCount,  DateTime? createdAt,  DateTime? updatedAt,  List<ListingImageEntity>? images,  UserEntity? owner,  CategoryEntity? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String ownerId,  String categoryId,  String title,  String description,  ListingCondition condition,  double dailyPrice,  double? weeklyPrice,  double depositAmount,  String locationCity,  String locationState,  double? latitude,  double? longitude,  bool isAvailable,  bool isActive,  int viewsCount,  DateTime? createdAt,  DateTime? updatedAt,  List<ListingImageEntity>? images,  UserEntity? owner,  CategoryEntity? category)  $default,) {final _that = this;
switch (_that) {
case _ListingEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String ownerId,  String categoryId,  String title,  String description,  ListingCondition condition,  double dailyPrice,  double? weeklyPrice,  double depositAmount,  String locationCity,  String locationState,  double? latitude,  double? longitude,  bool isAvailable,  bool isActive,  int viewsCount,  DateTime? createdAt,  DateTime? updatedAt,  List<ListingImageEntity>? images,  UserEntity? owner,  CategoryEntity? category)?  $default,) {final _that = this;
switch (_that) {
case _ListingEntity() when $default != null:
return $default(_that.id,_that.ownerId,_that.categoryId,_that.title,_that.description,_that.condition,_that.dailyPrice,_that.weeklyPrice,_that.depositAmount,_that.locationCity,_that.locationState,_that.latitude,_that.longitude,_that.isAvailable,_that.isActive,_that.viewsCount,_that.createdAt,_that.updatedAt,_that.images,_that.owner,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _ListingEntity implements ListingEntity {
  const _ListingEntity({required this.id, required this.ownerId, required this.categoryId, required this.title, required this.description, required this.condition, required this.dailyPrice, this.weeklyPrice, required this.depositAmount, required this.locationCity, required this.locationState, this.latitude, this.longitude, this.isAvailable = true, this.isActive = true, this.viewsCount = 0, this.createdAt, this.updatedAt, final  List<ListingImageEntity>? images, this.owner, this.category}): _images = images;
  

@override final  String id;
@override final  String ownerId;
@override final  String categoryId;
@override final  String title;
@override final  String description;
@override final  ListingCondition condition;
@override final  double dailyPrice;
@override final  double? weeklyPrice;
@override final  double depositAmount;
@override final  String locationCity;
@override final  String locationState;
@override final  double? latitude;
@override final  double? longitude;
@override@JsonKey() final  bool isAvailable;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  int viewsCount;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
 final  List<ListingImageEntity>? _images;
@override List<ListingImageEntity>? get images {
  final value = _images;
  if (value == null) return null;
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  UserEntity? owner;
@override final  CategoryEntity? category;

/// Create a copy of ListingEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingEntityCopyWith<_ListingEntity> get copyWith => __$ListingEntityCopyWithImpl<_ListingEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.dailyPrice, dailyPrice) || other.dailyPrice == dailyPrice)&&(identical(other.weeklyPrice, weeklyPrice) || other.weeklyPrice == weeklyPrice)&&(identical(other.depositAmount, depositAmount) || other.depositAmount == depositAmount)&&(identical(other.locationCity, locationCity) || other.locationCity == locationCity)&&(identical(other.locationState, locationState) || other.locationState == locationState)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,ownerId,categoryId,title,description,condition,dailyPrice,weeklyPrice,depositAmount,locationCity,locationState,latitude,longitude,isAvailable,isActive,viewsCount,createdAt,updatedAt,const DeepCollectionEquality().hash(_images),owner,category]);

@override
String toString() {
  return 'ListingEntity(id: $id, ownerId: $ownerId, categoryId: $categoryId, title: $title, description: $description, condition: $condition, dailyPrice: $dailyPrice, weeklyPrice: $weeklyPrice, depositAmount: $depositAmount, locationCity: $locationCity, locationState: $locationState, latitude: $latitude, longitude: $longitude, isAvailable: $isAvailable, isActive: $isActive, viewsCount: $viewsCount, createdAt: $createdAt, updatedAt: $updatedAt, images: $images, owner: $owner, category: $category)';
}


}

/// @nodoc
abstract mixin class _$ListingEntityCopyWith<$Res> implements $ListingEntityCopyWith<$Res> {
  factory _$ListingEntityCopyWith(_ListingEntity value, $Res Function(_ListingEntity) _then) = __$ListingEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String ownerId, String categoryId, String title, String description, ListingCondition condition, double dailyPrice, double? weeklyPrice, double depositAmount, String locationCity, String locationState, double? latitude, double? longitude, bool isAvailable, bool isActive, int viewsCount, DateTime? createdAt, DateTime? updatedAt, List<ListingImageEntity>? images, UserEntity? owner, CategoryEntity? category
});


@override $UserEntityCopyWith<$Res>? get owner;@override $CategoryEntityCopyWith<$Res>? get category;

}
/// @nodoc
class __$ListingEntityCopyWithImpl<$Res>
    implements _$ListingEntityCopyWith<$Res> {
  __$ListingEntityCopyWithImpl(this._self, this._then);

  final _ListingEntity _self;
  final $Res Function(_ListingEntity) _then;

/// Create a copy of ListingEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerId = null,Object? categoryId = null,Object? title = null,Object? description = null,Object? condition = null,Object? dailyPrice = null,Object? weeklyPrice = freezed,Object? depositAmount = null,Object? locationCity = null,Object? locationState = null,Object? latitude = freezed,Object? longitude = freezed,Object? isAvailable = null,Object? isActive = null,Object? viewsCount = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? images = freezed,Object? owner = freezed,Object? category = freezed,}) {
  return _then(_ListingEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as ListingCondition,dailyPrice: null == dailyPrice ? _self.dailyPrice : dailyPrice // ignore: cast_nullable_to_non_nullable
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
as List<ListingImageEntity>?,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserEntity?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity?,
  ));
}

/// Create a copy of ListingEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}/// Create a copy of ListingEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryEntityCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryEntityCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

// dart format on
