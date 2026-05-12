// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rentals_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(rentalRepository)
final rentalRepositoryProvider = RentalRepositoryProvider._();

final class RentalRepositoryProvider
    extends
        $FunctionalProvider<
          RentalRepository,
          RentalRepository,
          RentalRepository
        >
    with $Provider<RentalRepository> {
  RentalRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rentalRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rentalRepositoryHash();

  @$internal
  @override
  $ProviderElement<RentalRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RentalRepository create(Ref ref) {
    return rentalRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RentalRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RentalRepository>(value),
    );
  }
}

String _$rentalRepositoryHash() => r'bcc94eadb4fcae2e9c32191d396cd97bff4043f7';

@ProviderFor(MyRentalsNotifier)
final myRentalsProvider = MyRentalsNotifierProvider._();

final class MyRentalsNotifierProvider
    extends $AsyncNotifierProvider<MyRentalsNotifier, List<RentalEntity>> {
  MyRentalsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myRentalsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myRentalsNotifierHash();

  @$internal
  @override
  MyRentalsNotifier create() => MyRentalsNotifier();
}

String _$myRentalsNotifierHash() => r'e522c533e6dc6eae46e2e139d6a8b3505563bab4';

abstract class _$MyRentalsNotifier extends $AsyncNotifier<List<RentalEntity>> {
  FutureOr<List<RentalEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<RentalEntity>>, List<RentalEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<RentalEntity>>, List<RentalEntity>>,
              AsyncValue<List<RentalEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(MyListingRentalsNotifier)
final myListingRentalsProvider = MyListingRentalsNotifierProvider._();

final class MyListingRentalsNotifierProvider
    extends
        $AsyncNotifierProvider<MyListingRentalsNotifier, List<RentalEntity>> {
  MyListingRentalsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myListingRentalsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myListingRentalsNotifierHash();

  @$internal
  @override
  MyListingRentalsNotifier create() => MyListingRentalsNotifier();
}

String _$myListingRentalsNotifierHash() =>
    r'983910964d2249f046635db876ffc3f93bf8ad0e';

abstract class _$MyListingRentalsNotifier
    extends $AsyncNotifier<List<RentalEntity>> {
  FutureOr<List<RentalEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<RentalEntity>>, List<RentalEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<RentalEntity>>, List<RentalEntity>>,
              AsyncValue<List<RentalEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(rentalDetail)
final rentalDetailProvider = RentalDetailFamily._();

final class RentalDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<RentalEntity>,
          RentalEntity,
          FutureOr<RentalEntity>
        >
    with $FutureModifier<RentalEntity>, $FutureProvider<RentalEntity> {
  RentalDetailProvider._({
    required RentalDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'rentalDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$rentalDetailHash();

  @override
  String toString() {
    return r'rentalDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<RentalEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RentalEntity> create(Ref ref) {
    final argument = this.argument as String;
    return rentalDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RentalDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$rentalDetailHash() => r'7799b52f006f5bacd88fde8b39c70fbad5876695';

final class RentalDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<RentalEntity>, String> {
  RentalDetailFamily._()
    : super(
        retry: null,
        name: r'rentalDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RentalDetailProvider call(String id) =>
      RentalDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'rentalDetailProvider';
}

@ProviderFor(CreateRentalNotifier)
final createRentalProvider = CreateRentalNotifierProvider._();

final class CreateRentalNotifierProvider
    extends $AsyncNotifierProvider<CreateRentalNotifier, RentalEntity?> {
  CreateRentalNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createRentalProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createRentalNotifierHash();

  @$internal
  @override
  CreateRentalNotifier create() => CreateRentalNotifier();
}

String _$createRentalNotifierHash() =>
    r'b25c6bd1d5495d5e84dc40c72e15a446d40cd7f8';

abstract class _$CreateRentalNotifier extends $AsyncNotifier<RentalEntity?> {
  FutureOr<RentalEntity?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<RentalEntity?>, RentalEntity?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<RentalEntity?>, RentalEntity?>,
              AsyncValue<RentalEntity?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(UpdateRentalStatusNotifier)
final updateRentalStatusProvider = UpdateRentalStatusNotifierProvider._();

final class UpdateRentalStatusNotifierProvider
    extends $AsyncNotifierProvider<UpdateRentalStatusNotifier, void> {
  UpdateRentalStatusNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateRentalStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateRentalStatusNotifierHash();

  @$internal
  @override
  UpdateRentalStatusNotifier create() => UpdateRentalStatusNotifier();
}

String _$updateRentalStatusNotifierHash() =>
    r'ef7b9d60a0c50ef38c70f23260a58a579e875533';

abstract class _$UpdateRentalStatusNotifier extends $AsyncNotifier<void> {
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
