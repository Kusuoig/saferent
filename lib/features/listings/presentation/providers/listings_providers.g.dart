// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(listingRepository)
final listingRepositoryProvider = ListingRepositoryProvider._();

final class ListingRepositoryProvider
    extends
        $FunctionalProvider<
          ListingRepository,
          ListingRepository,
          ListingRepository
        >
    with $Provider<ListingRepository> {
  ListingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listingRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listingRepositoryHash();

  @$internal
  @override
  $ProviderElement<ListingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ListingRepository create(Ref ref) {
    return listingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListingRepository>(value),
    );
  }
}

String _$listingRepositoryHash() => r'b46aa158f2cd52aaa4114e4392abd9ad8228439a';

@ProviderFor(ListingsNotifier)
final listingsProvider = ListingsNotifierProvider._();

final class ListingsNotifierProvider
    extends $AsyncNotifierProvider<ListingsNotifier, List<ListingEntity>> {
  ListingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listingsNotifierHash();

  @$internal
  @override
  ListingsNotifier create() => ListingsNotifier();
}

String _$listingsNotifierHash() => r'f711fc26adf8c4204a211473d3466b5a5c13efe5';

abstract class _$ListingsNotifier extends $AsyncNotifier<List<ListingEntity>> {
  FutureOr<List<ListingEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ListingEntity>>, List<ListingEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ListingEntity>>, List<ListingEntity>>,
              AsyncValue<List<ListingEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(listingDetail)
final listingDetailProvider = ListingDetailFamily._();

final class ListingDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<ListingEntity>,
          ListingEntity,
          FutureOr<ListingEntity>
        >
    with $FutureModifier<ListingEntity>, $FutureProvider<ListingEntity> {
  ListingDetailProvider._({
    required ListingDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'listingDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$listingDetailHash();

  @override
  String toString() {
    return r'listingDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ListingEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ListingEntity> create(Ref ref) {
    final argument = this.argument as String;
    return listingDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ListingDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$listingDetailHash() => r'e14cd08fe8c9a5a68133f1f5b23cf8792ce23442';

final class ListingDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ListingEntity>, String> {
  ListingDetailFamily._()
    : super(
        retry: null,
        name: r'listingDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ListingDetailProvider call(String id) =>
      ListingDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'listingDetailProvider';
}

@ProviderFor(MyListingsNotifier)
final myListingsProvider = MyListingsNotifierProvider._();

final class MyListingsNotifierProvider
    extends $AsyncNotifierProvider<MyListingsNotifier, List<ListingEntity>> {
  MyListingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myListingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myListingsNotifierHash();

  @$internal
  @override
  MyListingsNotifier create() => MyListingsNotifier();
}

String _$myListingsNotifierHash() =>
    r'e9c1ce6adac4848b9ea996194b700c98956acbb7';

abstract class _$MyListingsNotifier
    extends $AsyncNotifier<List<ListingEntity>> {
  FutureOr<List<ListingEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ListingEntity>>, List<ListingEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ListingEntity>>, List<ListingEntity>>,
              AsyncValue<List<ListingEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(CreateListingNotifier)
final createListingProvider = CreateListingNotifierProvider._();

final class CreateListingNotifierProvider
    extends $AsyncNotifierProvider<CreateListingNotifier, void> {
  CreateListingNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createListingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createListingNotifierHash();

  @$internal
  @override
  CreateListingNotifier create() => CreateListingNotifier();
}

String _$createListingNotifierHash() =>
    r'b76d9ac2249cc8485e84ee4acbc3c9248432f084';

abstract class _$CreateListingNotifier extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(CreateListingForm)
final createListingFormProvider = CreateListingFormProvider._();

final class CreateListingFormProvider
    extends $NotifierProvider<CreateListingForm, CreateListingFormState> {
  CreateListingFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createListingFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createListingFormHash();

  @$internal
  @override
  CreateListingForm create() => CreateListingForm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateListingFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateListingFormState>(value),
    );
  }
}

String _$createListingFormHash() => r'8999732c5c7edfa49fab3671ee5d754d0f29df68';

abstract class _$CreateListingForm extends $Notifier<CreateListingFormState> {
  CreateListingFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<CreateListingFormState, CreateListingFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CreateListingFormState, CreateListingFormState>,
              CreateListingFormState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
