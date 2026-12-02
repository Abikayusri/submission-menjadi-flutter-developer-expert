// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tv_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(onTheAirTv)
final onTheAirTvProvider = OnTheAirTvProvider._();

final class OnTheAirTvProvider
    extends
        $FunctionalProvider<AsyncValue<List<Tv>>, List<Tv>, FutureOr<List<Tv>>>
    with $FutureModifier<List<Tv>>, $FutureProvider<List<Tv>> {
  OnTheAirTvProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onTheAirTvProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onTheAirTvHash();

  @$internal
  @override
  $FutureProviderElement<List<Tv>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Tv>> create(Ref ref) {
    return onTheAirTv(ref);
  }
}

String _$onTheAirTvHash() => r'652ca3fb7fc48693668ee2c1f31ff139c4dc247d';

@ProviderFor(popularTv)
final popularTvProvider = PopularTvProvider._();

final class PopularTvProvider
    extends
        $FunctionalProvider<AsyncValue<List<Tv>>, List<Tv>, FutureOr<List<Tv>>>
    with $FutureModifier<List<Tv>>, $FutureProvider<List<Tv>> {
  PopularTvProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'popularTvProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$popularTvHash();

  @$internal
  @override
  $FutureProviderElement<List<Tv>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Tv>> create(Ref ref) {
    return popularTv(ref);
  }
}

String _$popularTvHash() => r'2eb263a811b05186d4619bc46b7a270ec747fd12';

@ProviderFor(topRatedTv)
final topRatedTvProvider = TopRatedTvProvider._();

final class TopRatedTvProvider
    extends
        $FunctionalProvider<AsyncValue<List<Tv>>, List<Tv>, FutureOr<List<Tv>>>
    with $FutureModifier<List<Tv>>, $FutureProvider<List<Tv>> {
  TopRatedTvProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'topRatedTvProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$topRatedTvHash();

  @$internal
  @override
  $FutureProviderElement<List<Tv>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Tv>> create(Ref ref) {
    return topRatedTv(ref);
  }
}

String _$topRatedTvHash() => r'dc297cd89ebde86fb0e56ca138f43fe1db9d2ec6';

@ProviderFor(watchlistTv)
final watchlistTvProvider = WatchlistTvProvider._();

final class WatchlistTvProvider
    extends
        $FunctionalProvider<AsyncValue<List<Tv>>, List<Tv>, FutureOr<List<Tv>>>
    with $FutureModifier<List<Tv>>, $FutureProvider<List<Tv>> {
  WatchlistTvProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchlistTvProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchlistTvHash();

  @$internal
  @override
  $FutureProviderElement<List<Tv>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Tv>> create(Ref ref) {
    return watchlistTv(ref);
  }
}

String _$watchlistTvHash() => r'fa929533334993fb9c52c756cfe4bcd4cbd36b9a';

@ProviderFor(tvSearchResult)
final tvSearchResultProvider = TvSearchResultFamily._();

final class TvSearchResultProvider
    extends
        $FunctionalProvider<AsyncValue<List<Tv>>, List<Tv>, FutureOr<List<Tv>>>
    with $FutureModifier<List<Tv>>, $FutureProvider<List<Tv>> {
  TvSearchResultProvider._({
    required TvSearchResultFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'tvSearchResultProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tvSearchResultHash();

  @override
  String toString() {
    return r'tvSearchResultProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Tv>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Tv>> create(Ref ref) {
    final argument = this.argument as String;
    return tvSearchResult(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TvSearchResultProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tvSearchResultHash() => r'6d57c3f9c6fa81232be0861df73a2cd4d37029a1';

final class TvSearchResultFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Tv>>, String> {
  TvSearchResultFamily._()
    : super(
        retry: null,
        name: r'tvSearchResultProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TvSearchResultProvider call(String query) =>
      TvSearchResultProvider._(argument: query, from: this);

  @override
  String toString() => r'tvSearchResultProvider';
}

@ProviderFor(tvDetail)
final tvDetailProvider = TvDetailFamily._();

final class TvDetailProvider
    extends
        $FunctionalProvider<AsyncValue<TvDetail>, TvDetail, FutureOr<TvDetail>>
    with $FutureModifier<TvDetail>, $FutureProvider<TvDetail> {
  TvDetailProvider._({
    required TvDetailFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tvDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tvDetailHash();

  @override
  String toString() {
    return r'tvDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<TvDetail> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<TvDetail> create(Ref ref) {
    final argument = this.argument as int;
    return tvDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TvDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tvDetailHash() => r'f3e6bf7209035805f25a169c05fdcc0f16a29c7d';

final class TvDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<TvDetail>, int> {
  TvDetailFamily._()
    : super(
        retry: null,
        name: r'tvDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TvDetailProvider call(int id) => TvDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'tvDetailProvider';
}

@ProviderFor(tvRecommendations)
final tvRecommendationsProvider = TvRecommendationsFamily._();

final class TvRecommendationsProvider
    extends
        $FunctionalProvider<AsyncValue<List<Tv>>, List<Tv>, FutureOr<List<Tv>>>
    with $FutureModifier<List<Tv>>, $FutureProvider<List<Tv>> {
  TvRecommendationsProvider._({
    required TvRecommendationsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tvRecommendationsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tvRecommendationsHash();

  @override
  String toString() {
    return r'tvRecommendationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Tv>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Tv>> create(Ref ref) {
    final argument = this.argument as int;
    return tvRecommendations(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TvRecommendationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tvRecommendationsHash() => r'1835ebe69188623dffa1d613fcf61100e8d47ba7';

final class TvRecommendationsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Tv>>, int> {
  TvRecommendationsFamily._()
    : super(
        retry: null,
        name: r'tvRecommendationsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TvRecommendationsProvider call(int id) =>
      TvRecommendationsProvider._(argument: id, from: this);

  @override
  String toString() => r'tvRecommendationsProvider';
}

@ProviderFor(tvSeasonEpisodes)
final tvSeasonEpisodesProvider = TvSeasonEpisodesFamily._();

final class TvSeasonEpisodesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Episode>>,
          List<Episode>,
          FutureOr<List<Episode>>
        >
    with $FutureModifier<List<Episode>>, $FutureProvider<List<Episode>> {
  TvSeasonEpisodesProvider._({
    required TvSeasonEpisodesFamily super.from,
    required (int, int) super.argument,
  }) : super(
         retry: null,
         name: r'tvSeasonEpisodesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tvSeasonEpisodesHash();

  @override
  String toString() {
    return r'tvSeasonEpisodesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<Episode>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Episode>> create(Ref ref) {
    final argument = this.argument as (int, int);
    return tvSeasonEpisodes(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is TvSeasonEpisodesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tvSeasonEpisodesHash() => r'e294a5261ad6b6553e6ac32467c047cebc86993f';

final class TvSeasonEpisodesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Episode>>, (int, int)> {
  TvSeasonEpisodesFamily._()
    : super(
        retry: null,
        name: r'tvSeasonEpisodesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TvSeasonEpisodesProvider call(int tvId, int seasonNumber) =>
      TvSeasonEpisodesProvider._(argument: (tvId, seasonNumber), from: this);

  @override
  String toString() => r'tvSeasonEpisodesProvider';
}

@ProviderFor(TvWatchlistStatus)
final tvWatchlistStatusProvider = TvWatchlistStatusFamily._();

final class TvWatchlistStatusProvider
    extends $AsyncNotifierProvider<TvWatchlistStatus, bool> {
  TvWatchlistStatusProvider._({
    required TvWatchlistStatusFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tvWatchlistStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tvWatchlistStatusHash();

  @override
  String toString() {
    return r'tvWatchlistStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  TvWatchlistStatus create() => TvWatchlistStatus();

  @override
  bool operator ==(Object other) {
    return other is TvWatchlistStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tvWatchlistStatusHash() => r'a82e867a3463a73e99b254d6bd9682d644a77768';

final class TvWatchlistStatusFamily extends $Family
    with
        $ClassFamilyOverride<
          TvWatchlistStatus,
          AsyncValue<bool>,
          bool,
          FutureOr<bool>,
          int
        > {
  TvWatchlistStatusFamily._()
    : super(
        retry: null,
        name: r'tvWatchlistStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TvWatchlistStatusProvider call(int id) =>
      TvWatchlistStatusProvider._(argument: id, from: this);

  @override
  String toString() => r'tvWatchlistStatusProvider';
}

abstract class _$TvWatchlistStatus extends $AsyncNotifier<bool> {
  late final _$args = ref.$arg as int;
  int get id => _$args;

  FutureOr<bool> build(int id);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
