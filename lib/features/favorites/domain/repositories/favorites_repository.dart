import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/favorite_entity.dart';

abstract class FavoritesRepository {
  Future<Either<AppFailure, List<FavoriteEntity>>> getFavorites();
  Future<Either<AppFailure, Unit>> addFavorite(String listingId);
  Future<Either<AppFailure, Unit>> removeFavorite(String listingId);
  Future<Either<AppFailure, bool>> isFavorited(String listingId);
}
