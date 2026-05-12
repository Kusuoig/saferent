// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewEntity {

 String get id; String get rentalId; String get reviewerId; String get revieweeId; int get rating; String? get comment; DateTime get createdAt; UserEntity? get reviewer; RentalEntity? get rental;
/// Create a copy of ReviewEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewEntityCopyWith<ReviewEntity> get copyWith => _$ReviewEntityCopyWithImpl<ReviewEntity>(this as ReviewEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.rentalId, rentalId) || other.rentalId == rentalId)&&(identical(other.reviewerId, reviewerId) || other.reviewerId == reviewerId)&&(identical(other.revieweeId, revieweeId) || other.revieweeId == revieweeId)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.reviewer, reviewer) || other.reviewer == reviewer)&&(identical(other.rental, rental) || other.rental == rental));
}


@override
int get hashCode => Object.hash(runtimeType,id,rentalId,reviewerId,revieweeId,rating,comment,createdAt,reviewer,rental);

@override
String toString() {
  return 'ReviewEntity(id: $id, rentalId: $rentalId, reviewerId: $reviewerId, revieweeId: $revieweeId, rating: $rating, comment: $comment, createdAt: $createdAt, reviewer: $reviewer, rental: $rental)';
}


}

/// @nodoc
abstract mixin class $ReviewEntityCopyWith<$Res>  {
  factory $ReviewEntityCopyWith(ReviewEntity value, $Res Function(ReviewEntity) _then) = _$ReviewEntityCopyWithImpl;
@useResult
$Res call({
 String id, String rentalId, String reviewerId, String revieweeId, int rating, String? comment, DateTime createdAt, UserEntity? reviewer, RentalEntity? rental
});


$UserEntityCopyWith<$Res>? get reviewer;$RentalEntityCopyWith<$Res>? get rental;

}
/// @nodoc
class _$ReviewEntityCopyWithImpl<$Res>
    implements $ReviewEntityCopyWith<$Res> {
  _$ReviewEntityCopyWithImpl(this._self, this._then);

  final ReviewEntity _self;
  final $Res Function(ReviewEntity) _then;

/// Create a copy of ReviewEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rentalId = null,Object? reviewerId = null,Object? revieweeId = null,Object? rating = null,Object? comment = freezed,Object? createdAt = null,Object? reviewer = freezed,Object? rental = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rentalId: null == rentalId ? _self.rentalId : rentalId // ignore: cast_nullable_to_non_nullable
as String,reviewerId: null == reviewerId ? _self.reviewerId : reviewerId // ignore: cast_nullable_to_non_nullable
as String,revieweeId: null == revieweeId ? _self.revieweeId : revieweeId // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,reviewer: freezed == reviewer ? _self.reviewer : reviewer // ignore: cast_nullable_to_non_nullable
as UserEntity?,rental: freezed == rental ? _self.rental : rental // ignore: cast_nullable_to_non_nullable
as RentalEntity?,
  ));
}
/// Create a copy of ReviewEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get reviewer {
    if (_self.reviewer == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.reviewer!, (value) {
    return _then(_self.copyWith(reviewer: value));
  });
}/// Create a copy of ReviewEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RentalEntityCopyWith<$Res>? get rental {
    if (_self.rental == null) {
    return null;
  }

  return $RentalEntityCopyWith<$Res>(_self.rental!, (value) {
    return _then(_self.copyWith(rental: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReviewEntity].
extension ReviewEntityPatterns on ReviewEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewEntity value)  $default,){
final _that = this;
switch (_that) {
case _ReviewEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String rentalId,  String reviewerId,  String revieweeId,  int rating,  String? comment,  DateTime createdAt,  UserEntity? reviewer,  RentalEntity? rental)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewEntity() when $default != null:
return $default(_that.id,_that.rentalId,_that.reviewerId,_that.revieweeId,_that.rating,_that.comment,_that.createdAt,_that.reviewer,_that.rental);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String rentalId,  String reviewerId,  String revieweeId,  int rating,  String? comment,  DateTime createdAt,  UserEntity? reviewer,  RentalEntity? rental)  $default,) {final _that = this;
switch (_that) {
case _ReviewEntity():
return $default(_that.id,_that.rentalId,_that.reviewerId,_that.revieweeId,_that.rating,_that.comment,_that.createdAt,_that.reviewer,_that.rental);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String rentalId,  String reviewerId,  String revieweeId,  int rating,  String? comment,  DateTime createdAt,  UserEntity? reviewer,  RentalEntity? rental)?  $default,) {final _that = this;
switch (_that) {
case _ReviewEntity() when $default != null:
return $default(_that.id,_that.rentalId,_that.reviewerId,_that.revieweeId,_that.rating,_that.comment,_that.createdAt,_that.reviewer,_that.rental);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewEntity implements ReviewEntity {
  const _ReviewEntity({required this.id, required this.rentalId, required this.reviewerId, required this.revieweeId, required this.rating, this.comment, required this.createdAt, this.reviewer, this.rental});
  

@override final  String id;
@override final  String rentalId;
@override final  String reviewerId;
@override final  String revieweeId;
@override final  int rating;
@override final  String? comment;
@override final  DateTime createdAt;
@override final  UserEntity? reviewer;
@override final  RentalEntity? rental;

/// Create a copy of ReviewEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewEntityCopyWith<_ReviewEntity> get copyWith => __$ReviewEntityCopyWithImpl<_ReviewEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.rentalId, rentalId) || other.rentalId == rentalId)&&(identical(other.reviewerId, reviewerId) || other.reviewerId == reviewerId)&&(identical(other.revieweeId, revieweeId) || other.revieweeId == revieweeId)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.reviewer, reviewer) || other.reviewer == reviewer)&&(identical(other.rental, rental) || other.rental == rental));
}


@override
int get hashCode => Object.hash(runtimeType,id,rentalId,reviewerId,revieweeId,rating,comment,createdAt,reviewer,rental);

@override
String toString() {
  return 'ReviewEntity(id: $id, rentalId: $rentalId, reviewerId: $reviewerId, revieweeId: $revieweeId, rating: $rating, comment: $comment, createdAt: $createdAt, reviewer: $reviewer, rental: $rental)';
}


}

/// @nodoc
abstract mixin class _$ReviewEntityCopyWith<$Res> implements $ReviewEntityCopyWith<$Res> {
  factory _$ReviewEntityCopyWith(_ReviewEntity value, $Res Function(_ReviewEntity) _then) = __$ReviewEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String rentalId, String reviewerId, String revieweeId, int rating, String? comment, DateTime createdAt, UserEntity? reviewer, RentalEntity? rental
});


@override $UserEntityCopyWith<$Res>? get reviewer;@override $RentalEntityCopyWith<$Res>? get rental;

}
/// @nodoc
class __$ReviewEntityCopyWithImpl<$Res>
    implements _$ReviewEntityCopyWith<$Res> {
  __$ReviewEntityCopyWithImpl(this._self, this._then);

  final _ReviewEntity _self;
  final $Res Function(_ReviewEntity) _then;

/// Create a copy of ReviewEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rentalId = null,Object? reviewerId = null,Object? revieweeId = null,Object? rating = null,Object? comment = freezed,Object? createdAt = null,Object? reviewer = freezed,Object? rental = freezed,}) {
  return _then(_ReviewEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rentalId: null == rentalId ? _self.rentalId : rentalId // ignore: cast_nullable_to_non_nullable
as String,reviewerId: null == reviewerId ? _self.reviewerId : reviewerId // ignore: cast_nullable_to_non_nullable
as String,revieweeId: null == revieweeId ? _self.revieweeId : revieweeId // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,reviewer: freezed == reviewer ? _self.reviewer : reviewer // ignore: cast_nullable_to_non_nullable
as UserEntity?,rental: freezed == rental ? _self.rental : rental // ignore: cast_nullable_to_non_nullable
as RentalEntity?,
  ));
}

/// Create a copy of ReviewEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get reviewer {
    if (_self.reviewer == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.reviewer!, (value) {
    return _then(_self.copyWith(reviewer: value));
  });
}/// Create a copy of ReviewEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RentalEntityCopyWith<$Res>? get rental {
    if (_self.rental == null) {
    return null;
  }

  return $RentalEntityCopyWith<$Res>(_self.rental!, (value) {
    return _then(_self.copyWith(rental: value));
  });
}
}

// dart format on
