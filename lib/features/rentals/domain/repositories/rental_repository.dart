import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/rental_entity.dart';

class CreateRentalParams {
  final String listingId;
  final String ownerId;
  final DateTime startDate;
  final DateTime endDate;
  final double totalAmount;

  CreateRentalParams({
    required this.listingId,
    required this.ownerId,
    required this.startDate,
    required this.endDate,
    required this.totalAmount,
  });
}

abstract class RentalRepository {
  Future<Either<AppFailure, List<RentalEntity>>> getMyRentals();
  Future<Either<AppFailure, List<RentalEntity>>> getMyListingRentals();
  Future<Either<AppFailure, RentalEntity>> getRentalById(String id);
  Future<Either<AppFailure, RentalEntity>> createRental(CreateRentalParams params);
  Future<Either<AppFailure, Unit>> updateRentalStatus(String id, RentalStatus status);
}
