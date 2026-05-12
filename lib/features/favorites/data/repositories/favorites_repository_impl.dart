import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../../domain/entities/favorite_entity.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_remote_datasource.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesRemoteDataSource remoteDataSource;

  FavoritesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<AppFailure, List<FavoriteEntity>>> getFavorites() async {
    try {
      final models = await remoteDataSource.getFavorites();
      return Right(models.map((e) => e.toEntity()).toList());
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, Unit>> addFavorite(String listingId) async {
    try {
      await remoteDataSource.addFavorite(listingId);
      return const Right(unit);
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, Unit>> removeFavorite(String listingId) async {
    try {
      await remoteDataSource.removeFavorite(listingId);
      return const Right(unit);
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, bool>> isFavorited(String listingId) async {
    try {
      final result = await remoteDataSource.isFavorited(listingId);
      return Right(result);
    } on AppFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
