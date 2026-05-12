// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rental_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RentalModel {

 String get id;@JsonKey(name: 'listing_id') String get listingId;@JsonKey(name: 'renter_id') String get renterId;@JsonKey(name: 'owner_id') String get ownerId;@JsonKey(name: 'start_date') DateTime get startDate;@JsonKey(name: 'end_date') DateTime get endDate;@JsonKey(name: 'total_amount') double get totalAmount; String get status;@JsonKey(name: 'stripe_payment_intent_id') String? get stripePaymentIntentId;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;@JsonKey(name: 'listings') ListingModel? get listing;@JsonKey(name: 'renter') UserModel? get renter;@JsonKey(name: 'owner') UserModel? get owner;
/// Create a copy of RentalModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalModelCopyWith<RentalModel> get copyWith => _$RentalModelCopyWithImpl<RentalModel>(this as RentalModel, _$identity);

  /// Serializes this RentalModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalModel&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.renterId, renterId) || other.renterId == renterId)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.status, status) || other.status == status)&&(identical(other.stripePaymentIntentId, stripePaymentIntentId) || other.stripePaymentIntentId == stripePaymentIntentId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.listing, listing) || other.listing == listing)&&(identical(other.renter, renter) || other.renter == renter)&&(identical(other.owner, owner) || other.owner == owner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listingId,renterId,ownerId,startDate,endDate,totalAmount,status,stripePaymentIntentId,createdAt,updatedAt,listing,renter,owner);

@override
String toString() {
  return 'RentalModel(id: $id, listingId: $listingId, renterId: $renterId, ownerId: $ownerId, startDate: $startDate, endDate: $endDate, totalAmount: $totalAmount, status: $status, stripePaymentIntentId: $stripePaymentIntentId, createdAt: $createdAt, updatedAt: $updatedAt, listing: $listing, renter: $renter, owner: $owner)';
}


}

/// @nodoc
abstract mixin class $RentalModelCopyWith<$Res>  {
  factory $RentalModelCopyWith(RentalModel value, $Res Function(RentalModel) _then) = _$RentalModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'listing_id') String listingId,@JsonKey(name: 'renter_id') String renterId,@JsonKey(name: 'owner_id') String ownerId,@JsonKey(name: 'start_date') DateTime startDate,@JsonKey(name: 'end_date') DateTime endDate,@JsonKey(name: 'total_amount') double totalAmount, String status,@JsonKey(name: 'stripe_payment_intent_id') String? stripePaymentIntentId,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'listings') ListingModel? listing,@JsonKey(name: 'renter') UserModel? renter,@JsonKey(name: 'owner') UserModel? owner
});


$ListingModelCopyWith<$Res>? get listing;$UserModelCopyWith<$Res>? get renter;$UserModelCopyWith<$Res>? get owner;

}
/// @nodoc
class _$RentalModelCopyWithImpl<$Res>
    implements $RentalModelCopyWith<$Res> {
  _$RentalModelCopyWithImpl(this._self, this._then);

  final RentalModel _self;
  final $Res Function(RentalModel) _then;

/// Create a copy of RentalModel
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
as String,stripePaymentIntentId: freezed == stripePaymentIntentId ? _self.stripePaymentIntentId : stripePaymentIntentId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as ListingModel?,renter: freezed == renter ? _self.renter : renter // ignore: cast_nullable_to_non_nullable
as UserModel?,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}
/// Create a copy of RentalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingModelCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $ListingModelCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}/// Create a copy of RentalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get renter {
    if (_self.renter == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.renter!, (value) {
    return _then(_self.copyWith(renter: value));
  });
}/// Create a copy of RentalModel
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
}
}


/// Adds pattern-matching-related methods to [RentalModel].
extension RentalModelPatterns on RentalModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RentalModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RentalModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RentalModel value)  $default,){
final _that = this;
switch (_that) {
case _RentalModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RentalModel value)?  $default,){
final _that = this;
switch (_that) {
case _RentalModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'listing_id')  String listingId, @JsonKey(name: 'renter_id')  String renterId, @JsonKey(name: 'owner_id')  String ownerId, @JsonKey(name: 'start_date')  DateTime startDate, @JsonKey(name: 'end_date')  DateTime endDate, @JsonKey(name: 'total_amount')  double totalAmount,  String status, @JsonKey(name: 'stripe_payment_intent_id')  String? stripePaymentIntentId, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'listings')  ListingModel? listing, @JsonKey(name: 'renter')  UserModel? renter, @JsonKey(name: 'owner')  UserModel? owner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RentalModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'listing_id')  String listingId, @JsonKey(name: 'renter_id')  String renterId, @JsonKey(name: 'owner_id')  String ownerId, @JsonKey(name: 'start_date')  DateTime startDate, @JsonKey(name: 'end_date')  DateTime endDate, @JsonKey(name: 'total_amount')  double totalAmount,  String status, @JsonKey(name: 'stripe_payment_intent_id')  String? stripePaymentIntentId, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'listings')  ListingModel? listing, @JsonKey(name: 'renter')  UserModel? renter, @JsonKey(name: 'owner')  UserModel? owner)  $default,) {final _that = this;
switch (_that) {
case _RentalModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'listing_id')  String listingId, @JsonKey(name: 'renter_id')  String renterId, @JsonKey(name: 'owner_id')  String ownerId, @JsonKey(name: 'start_date')  DateTime startDate, @JsonKey(name: 'end_date')  DateTime endDate, @JsonKey(name: 'total_amount')  double totalAmount,  String status, @JsonKey(name: 'stripe_payment_intent_id')  String? stripePaymentIntentId, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'listings')  ListingModel? listing, @JsonKey(name: 'renter')  UserModel? renter, @JsonKey(name: 'owner')  UserModel? owner)?  $default,) {final _that = this;
switch (_that) {
case _RentalModel() when $default != null:
return $default(_that.id,_that.listingId,_that.renterId,_that.ownerId,_that.startDate,_that.endDate,_that.totalAmount,_that.status,_that.stripePaymentIntentId,_that.createdAt,_that.updatedAt,_that.listing,_that.renter,_that.owner);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RentalModel extends RentalModel {
  const _RentalModel({required this.id, @JsonKey(name: 'listing_id') required this.listingId, @JsonKey(name: 'renter_id') required this.renterId, @JsonKey(name: 'owner_id') required this.ownerId, @JsonKey(name: 'start_date') required this.startDate, @JsonKey(name: 'end_date') required this.endDate, @JsonKey(name: 'total_amount') required this.totalAmount, required this.status, @JsonKey(name: 'stripe_payment_intent_id') this.stripePaymentIntentId, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, @JsonKey(name: 'listings') this.listing, @JsonKey(name: 'renter') this.renter, @JsonKey(name: 'owner') this.owner}): super._();
  factory _RentalModel.fromJson(Map<String, dynamic> json) => _$RentalModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'listing_id') final  String listingId;
@override@JsonKey(name: 'renter_id') final  String renterId;
@override@JsonKey(name: 'owner_id') final  String ownerId;
@override@JsonKey(name: 'start_date') final  DateTime startDate;
@override@JsonKey(name: 'end_date') final  DateTime endDate;
@override@JsonKey(name: 'total_amount') final  double totalAmount;
@override final  String status;
@override@JsonKey(name: 'stripe_payment_intent_id') final  String? stripePaymentIntentId;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;
@override@JsonKey(name: 'listings') final  ListingModel? listing;
@override@JsonKey(name: 'renter') final  UserModel? renter;
@override@JsonKey(name: 'owner') final  UserModel? owner;

/// Create a copy of RentalModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RentalModelCopyWith<_RentalModel> get copyWith => __$RentalModelCopyWithImpl<_RentalModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RentalModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RentalModel&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.renterId, renterId) || other.renterId == renterId)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.status, status) || other.status == status)&&(identical(other.stripePaymentIntentId, stripePaymentIntentId) || other.stripePaymentIntentId == stripePaymentIntentId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.listing, listing) || other.listing == listing)&&(identical(other.renter, renter) || other.renter == renter)&&(identical(other.owner, owner) || other.owner == owner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listingId,renterId,ownerId,startDate,endDate,totalAmount,status,stripePaymentIntentId,createdAt,updatedAt,listing,renter,owner);

@override
String toString() {
  return 'RentalModel(id: $id, listingId: $listingId, renterId: $renterId, ownerId: $ownerId, startDate: $startDate, endDate: $endDate, totalAmount: $totalAmount, status: $status, stripePaymentIntentId: $stripePaymentIntentId, createdAt: $createdAt, updatedAt: $updatedAt, listing: $listing, renter: $renter, owner: $owner)';
}


}

/// @nodoc
abstract mixin class _$RentalModelCopyWith<$Res> implements $RentalModelCopyWith<$Res> {
  factory _$RentalModelCopyWith(_RentalModel value, $Res Function(_RentalModel) _then) = __$RentalModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'listing_id') String listingId,@JsonKey(name: 'renter_id') String renterId,@JsonKey(name: 'owner_id') String ownerId,@JsonKey(name: 'start_date') DateTime startDate,@JsonKey(name: 'end_date') DateTime endDate,@JsonKey(name: 'total_amount') double totalAmount, String status,@JsonKey(name: 'stripe_payment_intent_id') String? stripePaymentIntentId,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'listings') ListingModel? listing,@JsonKey(name: 'renter') UserModel? renter,@JsonKey(name: 'owner') UserModel? owner
});


@override $ListingModelCopyWith<$Res>? get listing;@override $UserModelCopyWith<$Res>? get renter;@override $UserModelCopyWith<$Res>? get owner;

}
/// @nodoc
class __$RentalModelCopyWithImpl<$Res>
    implements _$RentalModelCopyWith<$Res> {
  __$RentalModelCopyWithImpl(this._self, this._then);

  final _RentalModel _self;
  final $Res Function(_RentalModel) _then;

/// Create a copy of RentalModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? renterId = null,Object? ownerId = null,Object? startDate = null,Object? endDate = null,Object? totalAmount = null,Object? status = null,Object? stripePaymentIntentId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? listing = freezed,Object? renter = freezed,Object? owner = freezed,}) {
  return _then(_RentalModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as String,renterId: null == renterId ? _self.renterId : renterId // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,stripePaymentIntentId: freezed == stripePaymentIntentId ? _self.stripePaymentIntentId : stripePaymentIntentId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,listing: freezed == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as ListingModel?,renter: freezed == renter ? _self.renter : renter // ignore: cast_nullable_to_non_nullable
as UserModel?,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}

/// Create a copy of RentalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingModelCopyWith<$Res>? get listing {
    if (_self.listing == null) {
    return null;
  }

  return $ListingModelCopyWith<$Res>(_self.listing!, (value) {
    return _then(_self.copyWith(listing: value));
  });
}/// Create a copy of RentalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get renter {
    if (_self.renter == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.renter!, (value) {
    return _then(_self.copyWith(renter: value));
  });
}/// Create a copy of RentalModel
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
}
}

// dart format on
