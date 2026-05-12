// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_image_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingImageEntity {

 String get id; String get listingId; String get url; bool get isPrimary; int get sortOrder; DateTime? get createdAt;
/// Create a copy of ListingImageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingImageEntityCopyWith<ListingImageEntity> get copyWith => _$ListingImageEntityCopyWithImpl<ListingImageEntity>(this as ListingImageEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingImageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.url, url) || other.url == url)&&(identical(other.isPrimary, isPrimary) || other.isPrimary == isPrimary)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,listingId,url,isPrimary,sortOrder,createdAt);

@override
String toString() {
  return 'ListingImageEntity(id: $id, listingId: $listingId, url: $url, isPrimary: $isPrimary, sortOrder: $sortOrder, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ListingImageEntityCopyWith<$Res>  {
  factory $ListingImageEntityCopyWith(ListingImageEntity value, $Res Function(ListingImageEntity) _then) = _$ListingImageEntityCopyWithImpl;
@useResult
$Res call({
 String id, String listingId, String url, bool isPrimary, int sortOrder, DateTime? createdAt
});




}
/// @nodoc
class _$ListingImageEntityCopyWithImpl<$Res>
    implements $ListingImageEntityCopyWith<$Res> {
  _$ListingImageEntityCopyWithImpl(this._self, this._then);

  final ListingImageEntity _self;
  final $Res Function(ListingImageEntity) _then;

/// Create a copy of ListingImageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? url = null,Object? isPrimary = null,Object? sortOrder = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingImageEntity].
extension ListingImageEntityPatterns on ListingImageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingImageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingImageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingImageEntity value)  $default,){
final _that = this;
switch (_that) {
case _ListingImageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingImageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ListingImageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String listingId,  String url,  bool isPrimary,  int sortOrder,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingImageEntity() when $default != null:
return $default(_that.id,_that.listingId,_that.url,_that.isPrimary,_that.sortOrder,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String listingId,  String url,  bool isPrimary,  int sortOrder,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ListingImageEntity():
return $default(_that.id,_that.listingId,_that.url,_that.isPrimary,_that.sortOrder,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String listingId,  String url,  bool isPrimary,  int sortOrder,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ListingImageEntity() when $default != null:
return $default(_that.id,_that.listingId,_that.url,_that.isPrimary,_that.sortOrder,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _ListingImageEntity implements ListingImageEntity {
  const _ListingImageEntity({required this.id, required this.listingId, required this.url, this.isPrimary = false, this.sortOrder = 0, this.createdAt});
  

@override final  String id;
@override final  String listingId;
@override final  String url;
@override@JsonKey() final  bool isPrimary;
@override@JsonKey() final  int sortOrder;
@override final  DateTime? createdAt;

/// Create a copy of ListingImageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingImageEntityCopyWith<_ListingImageEntity> get copyWith => __$ListingImageEntityCopyWithImpl<_ListingImageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingImageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.url, url) || other.url == url)&&(identical(other.isPrimary, isPrimary) || other.isPrimary == isPrimary)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,listingId,url,isPrimary,sortOrder,createdAt);

@override
String toString() {
  return 'ListingImageEntity(id: $id, listingId: $listingId, url: $url, isPrimary: $isPrimary, sortOrder: $sortOrder, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ListingImageEntityCopyWith<$Res> implements $ListingImageEntityCopyWith<$Res> {
  factory _$ListingImageEntityCopyWith(_ListingImageEntity value, $Res Function(_ListingImageEntity) _then) = __$ListingImageEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String listingId, String url, bool isPrimary, int sortOrder, DateTime? createdAt
});




}
/// @nodoc
class __$ListingImageEntityCopyWithImpl<$Res>
    implements _$ListingImageEntityCopyWith<$Res> {
  __$ListingImageEntityCopyWithImpl(this._self, this._then);

  final _ListingImageEntity _self;
  final $Res Function(_ListingImageEntity) _then;

/// Create a copy of ListingImageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? url = null,Object? isPrimary = null,Object? sortOrder = null,Object? createdAt = freezed,}) {
  return _then(_ListingImageEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
