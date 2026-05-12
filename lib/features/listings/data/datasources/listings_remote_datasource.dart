import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:saferent/features/listings/domain/entities/listing_entity.dart';
import 'package:saferent/core/errors/failures.dart';
import '../../domain/repositories/listing_repository.dart';
import '../models/listing_model.dart';

abstract class ListingsRemoteDataSource {
  Future<List<ListingModel>> getListings({String? categoryId, String? search, int page = 1, int limit = 20});
  Future<ListingModel> getListingById(String id);
  Future<List<ListingModel>> getMyListings();
  Future<ListingModel> createListing(CreateListingParams params);
  Future<ListingModel> updateListing(String id, UpdateListingParams params);
  Future<void> deleteListing(String id);
  Future<void> toggleAvailability(String id, bool isAvailable);
}

class ListingsRemoteDataSourceImpl implements ListingsRemoteDataSource {
  final SupabaseClient supabase;

  ListingsRemoteDataSourceImpl({required this.supabase});

  @override
  Future<List<ListingModel>> getListings({String? categoryId, String? search, int page = 1, int limit = 20}) async {
    try {
      final offset = (page - 1) * limit;
      var query = supabase
          .from('listings')
          .select('*, listing_images(*), profiles!owner_id(*)')
          .eq('is_active', true)
          .eq('is_available', true);

      if (categoryId != null && categoryId.isNotEmpty) {
        query = query.eq('category_id', categoryId);
      }
      
      if (search != null && search.isNotEmpty) {
        query = query.ilike('title', '%$search%');
      }

      final response = await query.range(offset, offset + limit - 1).order('created_at', ascending: false);
      
      return (response as List).map((e) => ListingModel.fromSupabase(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<ListingModel> getListingById(String id) async {
    try {
      final response = await supabase
          .from('listings')
          .select('*, listing_images(*), profiles!owner_id(*)')
          .eq('id', id)
          .single();
          
      // Increment views
      await supabase.rpc('increment_views', params: {'listing_id': id});
      
      return ListingModel.fromSupabase(response);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<List<ListingModel>> getMyListings() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');
      
      final response = await supabase
          .from('listings')
          .select('*, listing_images(*)')
          .eq('owner_id', userId)
          .order('created_at', ascending: false);
          
      return (response as List).map((e) => ListingModel.fromSupabase(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<ListingModel> createListing(CreateListingParams params) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');
      
      String conditionStr = 'good';
      switch (params.condition) {
        case ListingCondition.new_: conditionStr = 'new'; break;
        case ListingCondition.likeNew: conditionStr = 'like_new'; break;
        case ListingCondition.good: conditionStr = 'good'; break;
        case ListingCondition.fair: conditionStr = 'fair'; break;
      }
      
      final listingData = {
        'owner_id': userId,
        'category_id': params.categoryId,
        'title': params.title,
        'description': params.description,
        'condition': conditionStr,
        'daily_price': params.dailyPrice,
        'weekly_price': params.weeklyPrice,
        'deposit_amount': params.depositAmount,
        'location_city': params.locationCity,
        'location_state': params.locationState,
      };
      
      final listingResponse = await supabase.from('listings').insert(listingData).select().single();
      final listingId = listingResponse['id'] as String;
      
      // Handle images (assuming they are already uploaded or just URLs for now based on params.imagePaths)
      if (params.imagePaths.isNotEmpty) {
        final imagesData = params.imagePaths.asMap().entries.map((entry) => {
          'listing_id': listingId,
          'url': entry.value,
          'is_primary': entry.key == 0,
          'sort_order': entry.key,
        }).toList();
        
        await supabase.from('listing_images').insert(imagesData);
      }
      
      return getListingById(listingId);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<ListingModel> updateListing(String id, UpdateListingParams params) async {
    try {
      final updates = <String, dynamic>{};
      if (params.title != null) updates['title'] = params.title;
      if (params.description != null) updates['description'] = params.description;
      if (params.dailyPrice != null) updates['daily_price'] = params.dailyPrice;
      if (params.weeklyPrice != null) updates['weekly_price'] = params.weeklyPrice;
      if (params.depositAmount != null) updates['deposit_amount'] = params.depositAmount;
      if (params.isAvailable != null) updates['is_available'] = params.isAvailable;
      
      if (params.condition != null) {
        switch (params.condition!) {
          case ListingCondition.new_: updates['condition'] = 'new'; break;
          case ListingCondition.likeNew: updates['condition'] = 'like_new'; break;
          case ListingCondition.good: updates['condition'] = 'good'; break;
          case ListingCondition.fair: updates['condition'] = 'fair'; break;
        }
      }
      
      updates['updated_at'] = DateTime.now().toIso8601String();
      
      await supabase.from('listings').update(updates).eq('id', id);
      return getListingById(id);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> deleteListing(String id) async {
    try {
      await supabase.from('listings').delete().eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> toggleAvailability(String id, bool isAvailable) async {
    try {
      await supabase.from('listings').update({'is_available': isAvailable}).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }
}
