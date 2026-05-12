import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:saferent/core/errors/failures.dart';
import '../../domain/repositories/rental_repository.dart';
import '../../domain/entities/rental_entity.dart';
import '../models/rental_model.dart';

abstract class RentalsRemoteDataSource {
  Future<List<RentalModel>> getMyRentals();
  Future<List<RentalModel>> getMyListingRentals();
  Future<RentalModel> getRentalById(String id);
  Future<RentalModel> createRental(CreateRentalParams params);
  Future<void> updateRentalStatus(String id, RentalStatus status);
}

class RentalsRemoteDataSourceImpl implements RentalsRemoteDataSource {
  final SupabaseClient supabase;

  RentalsRemoteDataSourceImpl({required this.supabase});

  @override
  Future<List<RentalModel>> getMyRentals() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final response = await supabase
          .from('rentals')
          .select('*, listings(*, listing_images(*)), profiles!owner_id(*)')
          .eq('renter_id', userId)
          .order('created_at', ascending: false);

      return (response as List).map((e) {
        // Need to correctly map profiles alias to owner for parsing
        e['owner'] = e['profiles']; 
        return RentalModel.fromSupabase(e);
      }).toList();
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<List<RentalModel>> getMyListingRentals() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final response = await supabase
          .from('rentals')
          .select('*, listings(*, listing_images(*)), profiles!renter_id(*)')
          .eq('owner_id', userId)
          .order('created_at', ascending: false);

      return (response as List).map((e) {
        e['renter'] = e['profiles'];
        return RentalModel.fromSupabase(e);
      }).toList();
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<RentalModel> getRentalById(String id) async {
    try {
      final response = await supabase
          .from('rentals')
          .select('*, listings(*, listing_images(*)), renter:profiles!renter_id(*), owner:profiles!owner_id(*)')
          .eq('id', id)
          .single();

      return RentalModel.fromSupabase(response);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<RentalModel> createRental(CreateRentalParams params) async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw const ServerFailure('No user logged in');

      final data = {
        'listing_id': params.listingId,
        'renter_id': userId,
        'owner_id': params.ownerId,
        'start_date': params.startDate.toIso8601String(),
        'end_date': params.endDate.toIso8601String(),
        'total_amount': params.totalAmount,
        'status': 'pending',
      };

      final response = await supabase.from('rentals').insert(data).select().single();
      return getRentalById(response['id']);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> updateRentalStatus(String id, RentalStatus status) async {
    try {
      String statusStr = 'pending';
      switch (status) {
        case RentalStatus.pending: statusStr = 'pending'; break;
        case RentalStatus.confirmed: statusStr = 'confirmed'; break;
        case RentalStatus.active: statusStr = 'active'; break;
        case RentalStatus.completed: statusStr = 'completed'; break;
        case RentalStatus.cancelled: statusStr = 'cancelled'; break;
        case RentalStatus.disputed: statusStr = 'disputed'; break;
      }

      await supabase.from('rentals').update({
        'status': statusStr,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }
}
