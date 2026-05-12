// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rental_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RentalEntity {

 String get id; String get listingId; String get renterId; String get ownerId; DateTime get startDate; DateTime get endDate; double get totalAmount; RentalStatus get status; String? get stripePaymentIntentId; DateTime? get createdAt; DateTime? get updatedAt; ListingEntity? get listing; UserEntity? get renter; UserEntity? get owner;
/// Create a copy of RentalEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalEntityCopyWith<RentalEntity> get copyWith => _$RentalEntityCopyWithImpl<RentalEntity>(this as RentalEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.renterId, renterId) || other.renterId == renterId)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.status, status) || other.status == status)&&(identical(other.stripePaymentIntentId, stripePaymentIntentId) || other.stripePaymentIntentId == stripePaymentIntentId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.listing, listing) || other.listing == listing)&&(identical(other.renter, renter) || other.renter == renter)&&(identical(other.owner, owner) || other.owner == owner));
}


@override
int get hashCode => Object.hash(runtimeType,id,listingId,renterId,ownerId,startDate,endDate,totalAmount,status,stripePaymentIntentId,createdAt,updatedAt,listing,renter,owner);

@override
String toString() {
  return 'RentalEntity(id: $id, listingId: $listingId, renterId: $renterId, ownerId: $ownerId, startDate: $startDate, endDate: $endDate, totalAmount: $totalAmount, status: $status, stripePaymentIntentId: $stripePaymentIntentId, createdAt: $createdAt, updatedAt: $updatedAt, listing: $listing, renter: $renter, owner: $owner)';
}


}

/// @nodoc
abstract mixin class $RentalEntityCopyWith<$Res>  {
  factory $RentalEntityCopyWith(RentalEntity value, $Res Function(RentalEntity) _then) = _$RentalEntityCopyWithImpl;
@useResult
$Res call({
 String id, String listingId, String renterId, String ownerId, DateTime startDate, DateTime endDate, double totalAmount, RentalStatus status, String? stripePaymentIntentId, DateTime? createdAt, DateTime? updatedAt, ListingEntity? listing, UserEntity? renter, UserEntity? owner
});


$ListingEntityCopyWith<$Res>? get listing;$UserEntityCopyWith<$Res>? get renter;$UserEntityCopyWith<$Res>? get owner;

}
/// @nodoc
class _$RentalEntityCopyWithImpl<$Res>
    implements $RentalEntityCopyWith<$Res> {
  _$RentalEntityCopyWithImpl(this._self, this._then);

  final RentalEntity _self;
  final $Res Function(RentalEntity) _then;

/// Create a copy of RentalEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? renterId = null,Object? ownerId = null,Object? startDate = null,Object? endDate = null,Object? totalAmount = null,Object? status = null,Object? stripePaymentIntentId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? listing = freezed,Object? renter = freezed,Object? owner = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,renterId: null == renterId ? _self.renterId : renterId // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RentalStatus,stripePaymentIntentId: freezed == stripePaymentIntentId ? _self.stripePaymentIntentId : stripePaymentIntentId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as ListingEntity?,renter: freezed == renter ? _self.renter : renter // ignore: cast_nullable_to_non_nullable
as UserEntity?,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserEntity?,
  ));
}
/// Create a copy of RentalEntity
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
}/// Create a copy of RentalEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get renter {
    if (_self.renter == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.renter!, (value) {
    return _then(_self.copyWith(renter: value));
  });
}/// Create a copy of RentalEntity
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
}
}


/// Adds pattern-matching-related methods to [RentalEntity].
extension RentalEntityPatterns on RentalEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RentalEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RentalEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RentalEntity value)  $default,){
final _that = this;
switch (_that) {
case _RentalEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RentalEntity value)?  $default,){
final _that = this;
switch (_that) {
case _RentalEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String listingId,  String renterId,  String ownerId,  DateTime startDate,  DateTime endDate,  double totalAmount,  RentalStatus status,  String? stripePaymentIntentId,  DateTime? createdAt,  DateTime? updatedAt,  ListingEntity? listing,  UserEntity? renter,  UserEntity? owner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RentalEntity() when $default != null:
return $default(_that.id,_that.listingId,_that.renterId,_that.ownerId,_that.startDate,_that.endDate,_that.totalAmount,_that.status,_that.stripePaymentIntentId,_that.createdAt,_that.updatedAt,_that.listing,_that.renter,_that.owner);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String listingId,  String renterId,  String ownerId,  DateTime startDate,  DateTime endDate,  double totalAmount,  RentalStatus status,  String? stripePaymentIntentId,  DateTime? createdAt,  DateTime? updatedAt,  ListingEntity? listing,  UserEntity? renter,  UserEntity? owner)  $default,) {final _that = this;
switch (_that) {
case _RentalEntity():
return $default(_that.id,_that.listingId,_that.renterId,_that.ownerId,_that.startDate,_that.endDate,_that.totalAmount,_that.status,_that.stripePaymentIntentId,_that.createdAt,_that.updatedAt,_that.listing,_that.renter,_that.owner);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String listingId,  String renterId,  String ownerId,  DateTime startDate,  DateTime endDate,  double totalAmount,  RentalStatus status,  String? stripePaymentIntentId,  DateTime? createdAt,  DateTime? updatedAt,  ListingEntity? listing,  UserEntity? renter,  UserEntity? owner)?  $default,) {final _that = this;
switch (_that) {
case _RentalEntity() when $default != null:
return $default(_that.id,_that.listingId,_that.renterId,_that.ownerId,_that.startDate,_that.endDate,_that.totalAmount,_that.status,_that.stripePaymentIntentId,_that.createdAt,_that.updatedAt,_that.listing,_that.renter,_that.owner);case _:
  return null;

}
}

}

/// @nodoc


class _RentalEntity implements RentalEntity {
  const _RentalEntity({required this.id, required this.listingId, required this.renterId, required this.ownerId, required this.startDate, required this.endDate, required this.totalAmount, required this.status, this.stripePaymentIntentId, this.createdAt, this.updatedAt, this.listing, this.renter, this.owner});
  

@override final  String id;
@override final  String listingId;
@override final  String renterId;
@override final  String ownerId;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override final  double totalAmount;
@override final  RentalStatus status;
@override final  String? stripePaymentIntentId;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
@override final  ListingEntity? listing;
@override final  UserEntity? renter;
@override final  UserEntity? owner;

/// Create a copy of RentalEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RentalEntityCopyWith<_RentalEntity> get copyWith => __$RentalEntityCopyWithImpl<_RentalEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RentalEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.renterId, renterId) || other.renterId == renterId)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.status, status) || other.status == status)&&(identical(other.stripePaymentIntentId, stripePaymentIntentId) || other.stripePaymentIntentId == stripePaymentIntentId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.listing, listing) || other.listing == listing)&&(identical(other.renter, renter) || other.renter == renter)&&(identical(other.owner, owner) || other.owner == owner));
}


@override
int get hashCode => Object.hash(runtimeType,id,listingId,renterId,ownerId,startDate,endDate,totalAmount,status,stripePaymentIntentId,createdAt,updatedAt,listing,renter,owner);

@override
String toString() {
  return 'RentalEntity(id: $id, listingId: $listingId, renterId: $renterId, ownerId: $ownerId, startDate: $startDate, endDate: $endDate, totalAmount: $totalAmount, status: $status, stripePaymentIntentId: $stripePaymentIntentId, createdAt: $createdAt, updatedAt: $updatedAt, listing: $listing, renter: $renter, owner: $owner)';
}


}

/// @nodoc
abstract mixin class _$RentalEntityCopyWith<$Res> implements $RentalEntityCopyWith<$Res> {
  factory _$RentalEntityCopyWith(_RentalEntity value, $Res Function(_RentalEntity) _then) = __$RentalEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String listingId, String renterId, String ownerId, DateTime startDate, DateTime endDate, double totalAmount, RentalStatus status, String? stripePaymentIntentId, DateTime? createdAt, DateTime? updatedAt, ListingEntity? listing, UserEntity? renter, UserEntity? owner
});


@override $ListingEntityCopyWith<$Res>? get listing;@override $UserEntityCopyWith<$Res>? get renter;@override $UserEntityCopyWith<$Res>? get owner;

}
/// @nodoc
class __$RentalEntityCopyWithImpl<$Res>
    implements _$RentalEntityCopyWith<$Res> {
  __$RentalEntityCopyWithImpl(this._self, this._then);

  final _RentalEntity _self;
  final $Res Function(_RentalEntity) _then;

/// Create a copy of RentalEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? renterId = null,Object? ownerId = null,Object? startDate = null,Object? endDate = null,Object? totalAmount = null,Object? status = null,Object? stripePaymentIntentId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? listing = freezed,Object? renter = freezed,Object? owner = freezed,}) {
  return _then(_RentalEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,renterId: null == renterId ? _self.renterId : renterId // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RentalStatus,stripePaymentIntentId: freezed == stripePaymentIntentId ? _self.stripePaymentIntentId : stripePaymentIntentId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as ListingEntity?,renter: freezed == renter ? _self.renter : renter // ignore: cast_nullable_to_non_nullable
as UserEntity?,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserEntity?,
  ));
}

/// Create a copy of RentalEntity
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
}/// Create a copy of RentalEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get renter {
    if (_self.renter == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.renter!, (value) {
    return _then(_self.copyWith(renter: value));
  });
}/// Create a copy of RentalEntity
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
}
}

// dart format on
