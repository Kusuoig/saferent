import 'package:fpdart/fpdart.dart';
import 'package:saferent/core/errors/failures.dart';
import '../entities/listing_entity.dart';

class CreateListingParams {
  final String categoryId;
  final String title;
  final String description;
  final ListingCondition condition;
  final double dailyPrice;
  final double? weeklyPrice;
  final double depositAmount;
  final String locationCity;
  final String locationState;
  final List<String> imagePaths;

  CreateListingParams({
    required this.categoryId,
    required this.title,
    required this.description,
    required this.condition,
    required this.dailyPrice,
    this.weeklyPrice,
    required this.depositAmount,
    required this.locationCity,
    required this.locationState,
    required this.imagePaths,
  });
}

class UpdateListingParams {
  final String? title;
  final String? description;
  final ListingCondition? condition;
  final double? dailyPrice;
  final double? weeklyPrice;
  final double? depositAmount;
  final bool? isAvailable;

  UpdateListingParams({
    this.title,
    this.description,
    this.condition,
    this.dailyPrice,
    this.weeklyPrice,
    this.depositAmount,
    this.isAvailable,
  });
}

abstract class ListingRepository {
  Future<Either<AppFailure, List<ListingEntity>>> getListings({
    String? categoryId,
    String? search,
    int page = 1,
    int limit = 20,
  });
  
  Future<Either<AppFailure, ListingEntity>> getListingById(String id);
  
  Future<Either<AppFailure, List<ListingEntity>>> getMyListings();
  
  Future<Either<AppFailure, ListingEntity>> createListing(CreateListingParams params);
  
  Future<Either<AppFailure, ListingEntity>> updateListing(String id, UpdateListingParams params);
  
  Future<Either<AppFailure, Unit>> deleteListing(String id);
  
  Future<Either<AppFailure, Unit>> toggleAvailability(String id, bool isAvailable);
}
