import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../repositories/listing_repository.dart';

class ToggleAvailabilityUseCase {
  final ListingRepository repository;

  ToggleAvailabilityUseCase(this.repository);

  Future<Either<AppFailure, Unit>> call(String id, bool isAvailable) {
    return repository.toggleAvailability(id, isAvailable);
  }
}
