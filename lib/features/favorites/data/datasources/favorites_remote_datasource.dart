import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:saferent/core/errors/failures.dart';
import '../models/favorite_model.dart';

abstract class FavoritesRemoteDataSource {
  Future<List<FavoriteModel>> getFavorites();
  Future<void> addFavorite(String listingId);
  Future<void> removeFavorite(String listingId);
  Future<bool> isFavorited(String listingId);
}

class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  final SupabaseClient supabase;

  FavoritesRemoteDataSourceImpl({required this.supabase});

  @override
  Future<List<FavoriteModel>> getFavorites() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final response = await supabase
          .from('favorites')
          .select('*, listings(*, listing_images(*), profiles!owner_id(*))')
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return (response as List).map((e) => FavoriteModel.fromSupabase(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> addFavorite(String listingId) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      await supabase.from('favorites').insert({
        'user_id': userId,
        'listing_id': listingId,
      });
    } on PostgrestException catch (e) {
      // Ignore unique constraint violation if already favorited
      if (e.code != '23505') {
        throw ServerFailure(e.message);
      }
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> removeFavorite(String listingId) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      await supabase
          .from('favorites')
          .delete()
          .eq('user_id', userId)
          .eq('listing_id', listingId);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<bool> isFavorited(String listingId) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) return false;

      final response = await supabase
          .from('favorites')
          .select('id')
          .eq('user_id', userId)
          .eq('listing_id', listingId)
          .limit(1)
          .maybeSingle();

      return response != null;
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }
}
