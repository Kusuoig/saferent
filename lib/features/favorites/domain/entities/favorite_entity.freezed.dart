// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorite_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavoriteEntity {

 String get id; String get userId; String get listingId; DateTime get createdAt; ListingEntity? get listing;
/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteEntityCopyWith<FavoriteEntity> get copyWith => _$FavoriteEntityCopyWithImpl<FavoriteEntity>(this as FavoriteEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.listing, listing) || other.listing == listing));
}


@override
int get hashCode => Object.hash(runtimeType,id,userId,listingId,createdAt,listing);

@override
String toString() {
  return 'FavoriteEntity(id: $id, userId: $userId, listingId: $listingId, createdAt: $createdAt, listing: $listing)';
}


}

/// @nodoc
abstract mixin class $FavoriteEntityCopyWith<$Res>  {
  factory $FavoriteEntityCopyWith(FavoriteEntity value, $Res Function(FavoriteEntity) _then) = _$FavoriteEntityCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String listingId, DateTime createdAt, ListingEntity? listing
});


$ListingEntityCopyWith<$Res>? get listing;

}
/// @nodoc
class _$FavoriteEntityCopyWithImpl<$Res>
    implements $FavoriteEntityCopyWith<$Res> {
  _$FavoriteEntityCopyWithImpl(this._self, this._then);

  final FavoriteEntity _self;
  final $Res Function(FavoriteEntity) _then;

/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? listingId = null,Object? createdAt = null,Object? listing = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as ListingEntity?,
  ));
}
/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingEntityCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $ListingEntityCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}


/// Adds pattern-matching-related methods to [FavoriteEntity].
extension FavoriteEntityPatterns on FavoriteEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoriteEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoriteEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoriteEntity value)  $default,){
final _that = this;
switch (_that) {
case _FavoriteEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoriteEntity value)?  $default,){
final _that = this;
switch (_that) {
case _FavoriteEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String listingId,  DateTime createdAt,  ListingEntity? listing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoriteEntity() when $default != null:
return $default(_that.id,_that.userId,_that.listingId,_that.createdAt,_that.listing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String listingId,  DateTime createdAt,  ListingEntity? listing)  $default,) {final _that = this;
switch (_that) {
case _FavoriteEntity():
return $default(_that.id,_that.userId,_that.listingId,_that.createdAt,_that.listing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String listingId,  DateTime createdAt,  ListingEntity? listing)?  $default,) {final _that = this;
switch (_that) {
case _FavoriteEntity() when $default != null:
return $default(_that.id,_that.userId,_that.listingId,_that.createdAt,_that.listing);case _:
  return null;

}
}

}

/// @nodoc


class _FavoriteEntity implements FavoriteEntity {
  const _FavoriteEntity({required this.id, required this.userId, required this.listingId, required this.createdAt, this.listing});
  

@override final  String id;
@override final  String userId;
@override final  String listingId;
@override final  DateTime createdAt;
@override final  ListingEntity? listing;

/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteEntityCopyWith<_FavoriteEntity> get copyWith => __$FavoriteEntityCopyWithImpl<_FavoriteEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.listing, listing) || other.listing == listing));
}


@override
int get hashCode => Object.hash(runtimeType,id,userId,listingId,createdAt,listing);

@override
String toString() {
  return 'FavoriteEntity(id: $id, userId: $userId, listingId: $listingId, createdAt: $createdAt, listing: $listing)';
}


}

/// @nodoc
abstract mixin class _$FavoriteEntityCopyWith<$Res> implements $FavoriteEntityCopyWith<$Res> {
  factory _$FavoriteEntityCopyWith(_FavoriteEntity value, $Res Function(_FavoriteEntity) _then) = __$FavoriteEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String listingId, DateTime createdAt, ListingEntity? listing
});


@override $ListingEntityCopyWith<$Res>? get listing;

}
/// @nodoc
class __$FavoriteEntityCopyWithImpl<$Res>
    implements _$FavoriteEntityCopyWith<$Res> {
  __$FavoriteEntityCopyWithImpl(this._self, this._then);

  final _FavoriteEntity _self;
  final $Res Function(_FavoriteEntity) _then;

/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? listingId = null,Object? createdAt = null,Object? listing = freezed,}) {
  return _then(_FavoriteEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as ListingEntity?,
  ));
}

/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingEntityCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $ListingEntityCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}

// dart format on
