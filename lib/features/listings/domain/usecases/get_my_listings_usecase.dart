import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/listing_entity.dart';
import '../repositories/listing_repository.dart';

class GetMyListingsUseCase {
  final ListingRepository repository;

  GetMyListingsUseCase(this.repository);

  Future<Either<AppFailure, List<ListingEntity>>> call() {
    return repository.getMyListings();
  }
}
