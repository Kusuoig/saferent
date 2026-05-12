import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/listing_entity.dart';
import '../repositories/listing_repository.dart';

class GetListingByIdUseCase {
  final ListingRepository repository;

  GetListingByIdUseCase(this.repository);

  Future<Either<AppFailure, ListingEntity>> call(String id) {
    return repository.getListingById(id);
  }
}
