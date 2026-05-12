import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:saferent/features/rentals/domain/entities/rental_entity.dart';
import 'package:saferent/features/listings/data/models/listing_model.dart';
import 'package:saferent/features/auth/data/models/user_model.dart';

part 'rental_model.freezed.dart';
part 'rental_model.g.dart';

@freezed
abstract class RentalModel with _$RentalModel {
  const RentalModel._();

  const factory RentalModel({
    required String id,
    @JsonKey(name: 'listing_id') required String listingId,
    @JsonKey(name: 'renter_id') required String renterId,
    @JsonKey(name: 'owner_id') required String ownerId,
    @JsonKey(name: 'start_date') required DateTime startDate,
    @JsonKey(name: 'end_date') required DateTime endDate,
    @JsonKey(name: 'total_amount') required double totalAmount,
    required String status,
    @JsonKey(name: 'stripe_payment_intent_id') String? stripePaymentIntentId,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    @JsonKey(name: 'listings') ListingModel? listing,
    @JsonKey(name: 'renter') UserModel? renter,
    @JsonKey(name: 'owner') UserModel? owner,
  }) = _RentalModel;

  factory RentalModel.fromJson(Map<String, dynamic> json) => _$RentalModelFromJson(json);

  factory RentalModel.fromSupabase(Map<String, dynamic> json) {
    ListingModel? listing;
    if (json['listings'] != null) {
      final l = json['listings'];
      listing = l is List ? (l.isNotEmpty ? ListingModel.fromSupabase(l.first) : null) : ListingModel.fromSupabase(l);
    }
    
    UserModel? renter;
    if (json['renter'] != null) {
      final r = json['renter'];
      renter = r is List ? (r.isNotEmpty ? UserModel.fromJson(r.first) : null) : UserModel.fromJson(r);
    }
    
    UserModel? owner;
    if (json['owner'] != null) {
      final o = json['owner'];
      owner = o is List ? (o.isNotEmpty ? UserModel.fromJson(o.first) : null) : UserModel.fromJson(o);
    }

    return RentalModel.fromJson(json).copyWith(
      listing: listing,
      renter: renter,
      owner: owner,
    );
  }

  RentalStatus _parseStatus(String stat) {
    switch (stat) {
      case 'pending': return RentalStatus.pending;
      case 'confirmed': return RentalStatus.confirmed;
      case 'active': return RentalStatus.active;
      case 'completed': return RentalStatus.completed;
      case 'cancelled': return RentalStatus.cancelled;
      case 'disputed': return RentalStatus.disputed;
      default: return RentalStatus.pending;
    }
  }

  RentalEntity toEntity() {
    return RentalEntity(
      id: id,
      listingId: listingId,
      renterId: renterId,
      ownerId: ownerId,
      startDate: startDate,
      endDate: endDate,
      totalAmount: totalAmount,
      status: _parseStatus(status),
      stripePaymentIntentId: stripePaymentIntentId,
      createdAt: createdAt,
      updatedAt: updatedAt,
      listing: listing?.toEntity(),
      renter: renter?.toEntity(),
      owner: owner?.toEntity(),
    );
  }
}
