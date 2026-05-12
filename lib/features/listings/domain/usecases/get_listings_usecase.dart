import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/listing_entity.dart';
import '../repositories/listing_repository.dart';

class GetListingsUseCase {
  final ListingRepository repository;

  GetListingsUseCase(this.repository);

  Future<Either<AppFailure, List<ListingEntity>>> call({
    String? categoryId,
    String? search,
    int page = 1,
    int limit = 20,
  }) {
    return repository.getListings(
      categoryId: categoryId,
      search: search,
      page: page,
      limit: limit,
    );
  }
}
