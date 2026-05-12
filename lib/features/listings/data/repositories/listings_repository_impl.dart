import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../../domain/entities/listing_entity.dart';
import '../../domain/repositories/listing_repository.dart';
import '../datasources/listings_remote_datasource.dart';

class ListingsRepositoryImpl implements ListingRepository {
  final ListingsRemoteDataSource remoteDataSource;

  ListingsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<AppFailure, List<ListingEntity>>> getListings({
    String? categoryId,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final models = await remoteDataSource.getListings(
        categoryId: categoryId,
        search: search,
        page: page,
        limit: limit,
      );
      return Right(models.map((e) => e.toEntity()).toList());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, ListingEntity>> getListingById(String id) async {
    try {
      final model = await remoteDataSource.getListingById(id);
      return Right(model.toEntity());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, List<ListingEntity>>> getMyListings() async {
    try {
      final models = await remoteDataSource.getMyListings();
      return Right(models.map((e) => e.toEntity()).toList());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, ListingEntity>> createListing(CreateListingParams params) async {
    try {
      final model = await remoteDataSource.createListing(params);
      return Right(model.toEntity());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, ListingEntity>> updateListing(String id, UpdateListingParams params) async {
    try {
      final model = await remoteDataSource.updateListing(id, params);
      return Right(model.toEntity());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, Unit>> deleteListing(String id) async {
    try {
      await remoteDataSource.deleteListing(id);
      return const Right(unit);
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, Unit>> toggleAvailability(String id, bool isAvailable) async {
    try {
      await remoteDataSource.toggleAvailability(id, isAvailable);
      return const Right(unit);
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
