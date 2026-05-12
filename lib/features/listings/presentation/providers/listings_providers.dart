import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/listing_entity.dart';
import '../../domain/repositories/listing_repository.dart';
import '../../data/datasources/listings_remote_datasource.dart';
import '../../data/repositories/listings_repository_impl.dart';

part 'listings_providers.g.dart';

@riverpod
ListingRepository listingRepository(Ref ref) {
  final supabase = Supabase.instance.client;
  final remoteDataSource = ListingsRemoteDataSourceImpl(supabase: supabase);
  return ListingsRepositoryImpl(remoteDataSource: remoteDataSource);
}

@riverpod
class ListingsNotifier extends _$ListingsNotifier {
  int _page = 1;
  bool _hasMore = true;
  String? _categoryId;
  String? _search;
  static const int _limit = 20;

  @override
  FutureOr<List<ListingEntity>> build() async {
    return _fetchListings();
  }

  Future<List<ListingEntity>> _fetchListings() async {
    final repository = ref.read(listingRepositoryProvider);
    final result = await repository.getListings(
      categoryId: _categoryId,
      search: _search,
      page: _page,
      limit: _limit,
    );

    return result.fold((failure) => throw Exception(failure.message), (
      listings,
    ) {
      _hasMore = listings.length == _limit;
      return listings;
    });
  }

  Future<void> refresh() async {
    _page = 1;
    _hasMore = true;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchListings());
  }

  Future<void> loadMore() async {
    if (state.isLoading || !_hasMore) return;

    _page++;
    final currentListings = state.value ?? [];

    final result = await ref
        .read(listingRepositoryProvider)
        .getListings(
          categoryId: _categoryId,
          search: _search,
          page: _page,
          limit: _limit,
        );

    result.fold(
      (failure) {
        // Handle error, maybe revert page?
        _page--;
      },
      (newListings) {
        _hasMore = newListings.length == _limit;
        state = AsyncValue.data([...currentListings, ...newListings]);
      },
    );
  }

  void setFilter({String? categoryId, String? search}) {
    _categoryId = categoryId;
    _search = search;
    refresh();
  }
}

@riverpod
Future<ListingEntity> listingDetail(Ref ref, String id) async {
  final repository = ref.read(listingRepositoryProvider);
  final result = await repository.getListingById(id);
  return result.fold(
    (failure) => throw Exception(failure.message),
    (listing) => listing,
  );
}

@riverpod
class MyListingsNotifier extends _$MyListingsNotifier {
  @override
  FutureOr<List<ListingEntity>> build() async {
    final repository = ref.read(listingRepositoryProvider);
    final result = await repository.getMyListings();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (listings) => listings,
    );
  }
}

@riverpod
class CreateListingNotifier extends _$CreateListingNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> createListing(CreateListingParams params) async {
    state = const AsyncValue.loading();
    final repository = ref.read(listingRepositoryProvider);
    final result = await repository.createListing(params);

    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => const AsyncValue.data(null),
    );
  }
}

class CreateListingFormState {
  final int currentStep;
  final String title;
  final String description;
  final String categoryId;
  final ListingCondition condition;
  final double dailyPrice;
  final double? weeklyPrice;
  final double depositAmount;
  final String city;
  final String stateStr;
  final List<String> imagePaths;

  const CreateListingFormState({
    this.currentStep = 0,
    this.title = '',
    this.description = '',
    this.categoryId = '1',
    this.condition = ListingCondition.good,
    this.dailyPrice = 0.0,
    this.weeklyPrice,
    this.depositAmount = 0.0,
    this.city = '',
    this.stateStr = '',
    this.imagePaths = const [],
  });

  CreateListingFormState copyWith({
    int? currentStep,
    String? title,
    String? description,
    String? categoryId,
    ListingCondition? condition,
    double? dailyPrice,
    double? weeklyPrice,
    double? depositAmount,
    String? city,
    String? stateStr,
    List<String>? imagePaths,
    bool clearWeeklyPrice = false,
  }) {
    return CreateListingFormState(
      currentStep: currentStep ?? this.currentStep,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      condition: condition ?? this.condition,
      dailyPrice: dailyPrice ?? this.dailyPrice,
      weeklyPrice: clearWeeklyPrice ? null : (weeklyPrice ?? this.weeklyPrice),
      depositAmount: depositAmount ?? this.depositAmount,
      city: city ?? this.city,
      stateStr: stateStr ?? this.stateStr,
      imagePaths: imagePaths ?? this.imagePaths,
    );
  }
}

@riverpod
class CreateListingForm extends _$CreateListingForm {
  @override
  CreateListingFormState build() {
    return const CreateListingFormState();
  }

  void updateField({
    String? title,
    String? description,
    String? categoryId,
    ListingCondition? condition,
    double? dailyPrice,
    double? weeklyPrice,
    double? depositAmount,
    String? city,
    String? stateStr,
    bool clearWeeklyPrice = false,
  }) {
    state = state.copyWith(
      title: title,
      description: description,
      categoryId: categoryId,
      condition: condition,
      dailyPrice: dailyPrice,
      weeklyPrice: weeklyPrice,
      depositAmount: depositAmount,
      city: city,
      stateStr: stateStr,
      clearWeeklyPrice: clearWeeklyPrice,
    );
  }

  void addImage(String path) {
    state = state.copyWith(imagePaths: [...state.imagePaths, path]);
  }

  void nextStep() {
    if (state.currentStep < 3) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void prevStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }
}
