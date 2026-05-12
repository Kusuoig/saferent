import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../../domain/entities/rental_entity.dart';
import '../../domain/repositories/rental_repository.dart';
import '../datasources/rentals_remote_datasource.dart';

class RentalRepositoryImpl implements RentalRepository {
  final RentalsRemoteDataSource remoteDataSource;

  RentalRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<AppFailure, List<RentalEntity>>> getMyRentals() async {
    try {
      final models = await remoteDataSource.getMyRentals();
      return Right(models.map((e) => e.toEntity()).toList());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, List<RentalEntity>>> getMyListingRentals() async {
    try {
      final models = await remoteDataSource.getMyListingRentals();
      return Right(models.map((e) => e.toEntity()).toList());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, RentalEntity>> getRentalById(String id) async {
    try {
      final model = await remoteDataSource.getRentalById(id);
      return Right(model.toEntity());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, RentalEntity>> createRental(CreateRentalParams params) async {
    try {
      final model = await remoteDataSource.createRental(params);
      return Right(model.toEntity());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, Unit>> updateRentalStatus(String id, RentalStatus status) async {
    try {
      await remoteDataSource.updateRentalStatus(id, status);
      return const Right(unit);
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
