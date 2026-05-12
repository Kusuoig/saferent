import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/listing_entity.dart';
import '../repositories/listing_repository.dart';

class CreateListingUseCase {
  final ListingRepository repository;

  CreateListingUseCase(this.repository);

  Future<Either<AppFailure, ListingEntity>> call(CreateListingParams params) {
    return repository.createListing(params);
  }
}
