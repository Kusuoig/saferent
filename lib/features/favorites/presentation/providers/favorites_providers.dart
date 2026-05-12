import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/favorite_entity.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../data/datasources/favorites_remote_datasource.dart';
import '../../data/repositories/favorites_repository_impl.dart';

part 'favorites_providers.g.dart';

@riverpod
FavoritesRepository favoritesRepository(Ref ref) {
  final supabase = Supabase.instance.client;
  final remoteDataSource = FavoritesRemoteDataSourceImpl(supabase: supabase);
  return FavoritesRepositoryImpl(remoteDataSource: remoteDataSource);
}

@riverpod
class FavoritesNotifier extends _$FavoritesNotifier {
  @override
  FutureOr<List<FavoriteEntity>> build() async {
    return _fetchFavorites();
  }

  Future<List<FavoriteEntity>> _fetchFavorites() async {
    final repository = ref.read(favoritesRepositoryProvider);
    final result = await repository.getFavorites();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (favorites) => favorites,
    );
  }

  Future<void> toggle(String listingId) async {
    final previousState = state.value ?? [];
    
    // Check if it's already favorited
    final isFavorited = previousState.any((f) => f.listingId == listingId);
    
    // Optimistic update
    if (isFavorited) {
      state = AsyncValue.data(previousState.where((f) => f.listingId != listingId).toList());
    } else {
      // We can't optimistically insert a full FavoriteEntity easily without the listing details,
      // but we can just trigger a refresh or add a dummy one.
      // Best approach for a robust optimistic update requires the listing object, 
      // but for simplicity we will just call the API and refresh.
    }

    final repository = ref.read(favoritesRepositoryProvider);
    
    try {
      if (isFavorited) {
        await repository.removeFavorite(listingId);
      } else {
        await repository.addFavorite(listingId);
      }
      
      // Refresh to get actual full state
      state = const AsyncValue.loading();
      state = await AsyncValue.guard(() => _fetchFavorites());
    } catch (e) {
      // Revert on error
      state = AsyncValue.data(previousState);
    }
  }
}

@riverpod
Future<bool> isFavorited(Ref ref, String listingId) async {
  // We can derive this from the favorites list if it's loaded to save network calls
  final favorites = ref.watch(favoritesProvider).value;
  if (favorites != null) {
    return favorites.any((f) => f.listingId == listingId);
  }
  
  final repository = ref.read(favoritesRepositoryProvider);
  final result = await repository.isFavorited(listingId);
  return result.fold(
    (failure) => false,
    (isFav) => isFav,
  );
}
