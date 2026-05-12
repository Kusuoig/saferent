import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';
import 'package:saferent/features/listings/domain/entities/listing_entity.dart';
import 'package:saferent/features/auth/domain/entities/user_entity.dart';

part 'rental_entity.freezed.dart';

enum RentalStatus {
  pending,
  confirmed,
  active,
  completed,
  cancelled,
  disputed
}

extension RentalStatusX on RentalStatus {
  String get label {
    switch (this) {
      case RentalStatus.pending: return 'Pendiente';
      case RentalStatus.confirmed: return 'Confirmado';
      case RentalStatus.active: return 'En curso';
      case RentalStatus.completed: return 'Completado';
      case RentalStatus.cancelled: return 'Cancelado';
      case RentalStatus.disputed: return 'En disputa';
    }
  }

  Color get color {
    switch (this) {
      case RentalStatus.pending: return const Color(0xFFF5ACAC); // rose400
      case RentalStatus.confirmed: return const Color(0xFFE15252); // rose600
      case RentalStatus.active: return const Color(0xFF400F0F); // darkMaroon
      case RentalStatus.completed: return Colors.grey;
      case RentalStatus.cancelled: return const Color(0xFFFCE4E4); // rose200
      case RentalStatus.disputed: return const Color(0xFFED7C7C); // rose500
    }
  }
}

@freezed
abstract class RentalEntity with _$RentalEntity {
  const factory RentalEntity({
    required String id,
    required String listingId,
    required String renterId,
    required String ownerId,
    required DateTime startDate,
    required DateTime endDate,
    required double totalAmount,
    required RentalStatus status,
    String? stripePaymentIntentId,
    DateTime? createdAt,
    DateTime? updatedAt,
    ListingEntity? listing,
    UserEntity? renter,
    UserEntity? owner,
  }) = _RentalEntity;
}
