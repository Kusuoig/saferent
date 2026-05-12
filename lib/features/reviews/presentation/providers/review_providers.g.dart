// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(reviewRepository)
final reviewRepositoryProvider = ReviewRepositoryProvider._();

final class ReviewRepositoryProvider
    extends
        $FunctionalProvider<
          ReviewRepository,
          ReviewRepository,
          ReviewRepository
        >
    with $Provider<ReviewRepository> {
  ReviewRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReviewRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReviewRepository create(Ref ref) {
    return reviewRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReviewRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReviewRepository>(value),
    );
  }
}

String _$reviewRepositoryHash() => r'c7a99d244498b1f488974a6eae615d2e05ff7da0';

@ProviderFor(userReviews)
final userReviewsProvider = UserReviewsFamily._();

final class UserReviewsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ReviewEntity>>,
          List<ReviewEntity>,
          FutureOr<List<ReviewEntity>>
        >
    with
        $FutureModifier<List<ReviewEntity>>,
        $FutureProvider<List<ReviewEntity>> {
  UserReviewsProvider._({
    required UserReviewsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'userReviewsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userReviewsHash();

  @override
  String toString() {
    return r'userReviewsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ReviewEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ReviewEntity>> create(Ref ref) {
    final argument = this.argument as String;
    return userReviews(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UserReviewsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userReviewsHash() => r'5816451c9e8aa3ea6a7ea1d942e224e71c30fc49';

final class UserReviewsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ReviewEntity>>, String> {
  UserReviewsFamily._()
    : super(
        retry: null,
        name: r'userReviewsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserReviewsProvider call(String userId) =>
      UserReviewsProvider._(argument: userId, from: this);

  @override
  String toString() => r'userReviewsProvider';
}

@ProviderFor(LeaveReviewNotifier)
final leaveReviewProvider = LeaveReviewNotifierProvider._();

final class LeaveReviewNotifierProvider
    extends $AsyncNotifierProvider<LeaveReviewNotifier, void> {
  LeaveReviewNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leaveReviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leaveReviewNotifierHash();

  @$internal
  @override
  LeaveReviewNotifier create() => LeaveReviewNotifier();
}

String _$leaveReviewNotifierHash() =>
    r'41fb3e2a7818d7b17d34fbd445a97655d2893949';

abstract class _$LeaveReviewNotifier extends $AsyncNotifier<void> {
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
