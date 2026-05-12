import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/rental_entity.dart';
import '../../domain/repositories/rental_repository.dart';
import '../../data/datasources/rentals_remote_datasource.dart';
import '../../data/repositories/rental_repository_impl.dart';

part 'rentals_providers.g.dart';

@riverpod
RentalRepository rentalRepository(Ref ref) {
  final supabase = Supabase.instance.client;
  final remoteDataSource = RentalsRemoteDataSourceImpl(supabase: supabase);
  return RentalRepositoryImpl(remoteDataSource: remoteDataSource);
}

@riverpod
class MyRentalsNotifier extends _$MyRentalsNotifier {
  @override
  FutureOr<List<RentalEntity>> build() async {
    return _fetchMyRentals();
  }

  Future<List<RentalEntity>> _fetchMyRentals() async {
    final repository = ref.read(rentalRepositoryProvider);
    final result = await repository.getMyRentals();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (rentals) => rentals,
    );
  }
}

@riverpod
class MyListingRentalsNotifier extends _$MyListingRentalsNotifier {
  @override
  FutureOr<List<RentalEntity>> build() async {
    return _fetchMyListingRentals();
  }

  Future<List<RentalEntity>> _fetchMyListingRentals() async {
    final repository = ref.read(rentalRepositoryProvider);
    final result = await repository.getMyListingRentals();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (rentals) => rentals,
    );
  }
}

@riverpod
Future<RentalEntity> rentalDetail(Ref ref, String id) async {
  final repository = ref.read(rentalRepositoryProvider);
  final result = await repository.getRentalById(id);
  return result.fold(
    (failure) => throw Exception(failure.message),
    (rental) => rental,
  );
}

@riverpod
class CreateRentalNotifier extends _$CreateRentalNotifier {
  @override
  FutureOr<RentalEntity?> build() {
    return null;
  }

  Future<void> createRental(CreateRentalParams params) async {
    state = const AsyncValue.loading();
    final repository = ref.read(rentalRepositoryProvider);
    final result = await repository.createRental(params);
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (rental) => AsyncValue.data(rental),
    );
  }
}

@riverpod
class UpdateRentalStatusNotifier extends _$UpdateRentalStatusNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> updateStatus(String id, RentalStatus status) async {
    state = const AsyncValue.loading();
    final repository = ref.read(rentalRepositoryProvider);
    final result = await repository.updateRentalStatus(id, status);
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) {
        // Invalidate detail to refresh
        ref.invalidate(rentalDetailProvider(id));
        ref.invalidate(myRentalsProvider);
        ref.invalidate(myListingRentalsProvider);
        return const AsyncValue.data(null);
      },
    );
  }
}
