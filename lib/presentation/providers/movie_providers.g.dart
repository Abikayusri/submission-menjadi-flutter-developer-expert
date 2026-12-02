// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(nowPlayingMovies)
final nowPlayingMoviesProvider = NowPlayingMoviesProvider._();

final class NowPlayingMoviesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Movie>>,
          List<Movie>,
          FutureOr<List<Movie>>
        >
    with $FutureModifier<List<Movie>>, $FutureProvider<List<Movie>> {
  NowPlayingMoviesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nowPlayingMoviesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nowPlayingMoviesHash();

  @$internal
  @override
  $FutureProviderElement<List<Movie>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Movie>> create(Ref ref) {
    return nowPlayingMovies(ref);
  }
}

String _$nowPlayingMoviesHash() => r'766cfa9339e89e8eb5ce7b8107abc2ad4cf71c64';

@ProviderFor(popularMovies)
final popularMoviesProvider = PopularMoviesProvider._();

final class PopularMoviesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Movie>>,
          List<Movie>,
          FutureOr<List<Movie>>
        >
    with $FutureModifier<List<Movie>>, $FutureProvider<List<Movie>> {
  PopularMoviesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'popularMoviesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$popularMoviesHash();

  @$internal
  @override
  $FutureProviderElement<List<Movie>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Movie>> create(Ref ref) {
    return popularMovies(ref);
  }
}

String _$popularMoviesHash() => r'4f90cd2c37e26a8d1029c946b7b0ac723f9b6625';

@ProviderFor(topRatedMovies)
final topRatedMoviesProvider = TopRatedMoviesProvider._();

final class TopRatedMoviesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Movie>>,
          List<Movie>,
          FutureOr<List<Movie>>
        >
    with $FutureModifier<List<Movie>>, $FutureProvider<List<Movie>> {
  TopRatedMoviesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'topRatedMoviesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$topRatedMoviesHash();

  @$internal
  @override
  $FutureProviderElement<List<Movie>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Movie>> create(Ref ref) {
    return topRatedMovies(ref);
  }
}

String _$topRatedMoviesHash() => r'afabce62ed6bc3c7f60fccd755e124133827475e';

@ProviderFor(watchlistMovies)
final watchlistMoviesProvider = WatchlistMoviesProvider._();

final class WatchlistMoviesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Movie>>,
          List<Movie>,
          FutureOr<List<Movie>>
        >
    with $FutureModifier<List<Movie>>, $FutureProvider<List<Movie>> {
  WatchlistMoviesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchlistMoviesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchlistMoviesHash();

  @$internal
  @override
  $FutureProviderElement<List<Movie>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Movie>> create(Ref ref) {
    return watchlistMovies(ref);
  }
}

String _$watchlistMoviesHash() => r'8aa6b395469c5c82f66e53dd63140406f2463650';

@ProviderFor(movieSearchResult)
final movieSearchResultProvider = MovieSearchResultFamily._();

final class MovieSearchResultProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Movie>>,
          List<Movie>,
          FutureOr<List<Movie>>
        >
    with $FutureModifier<List<Movie>>, $FutureProvider<List<Movie>> {
  MovieSearchResultProvider._({
    required MovieSearchResultFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'movieSearchResultProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$movieSearchResultHash();

  @override
  String toString() {
    return r'movieSearchResultProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Movie>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Movie>> create(Ref ref) {
    final argument = this.argument as String;
    return movieSearchResult(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MovieSearchResultProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$movieSearchResultHash() => r'6489c5b08061b76940bc47b6840d93c650a06f22';

final class MovieSearchResultFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Movie>>, String> {
  MovieSearchResultFamily._()
    : super(
        retry: null,
        name: r'movieSearchResultProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MovieSearchResultProvider call(String query) =>
      MovieSearchResultProvider._(argument: query, from: this);

  @override
  String toString() => r'movieSearchResultProvider';
}

@ProviderFor(movieDetail)
final movieDetailProvider = MovieDetailFamily._();

final class MovieDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<MovieDetail>,
          MovieDetail,
          FutureOr<MovieDetail>
        >
    with $FutureModifier<MovieDetail>, $FutureProvider<MovieDetail> {
  MovieDetailProvider._({
    required MovieDetailFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'movieDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$movieDetailHash();

  @override
  String toString() {
    return r'movieDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MovieDetail> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MovieDetail> create(Ref ref) {
    final argument = this.argument as int;
    return movieDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MovieDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$movieDetailHash() => r'0f54e532e721de35f7320ba0c0e0bc99e6ee7bf1';

final class MovieDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MovieDetail>, int> {
  MovieDetailFamily._()
    : super(
        retry: null,
        name: r'movieDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MovieDetailProvider call(int id) =>
      MovieDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'movieDetailProvider';
}

@ProviderFor(movieRecommendations)
final movieRecommendationsProvider = MovieRecommendationsFamily._();

final class MovieRecommendationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Movie>>,
          List<Movie>,
          FutureOr<List<Movie>>
        >
    with $FutureModifier<List<Movie>>, $FutureProvider<List<Movie>> {
  MovieRecommendationsProvider._({
    required MovieRecommendationsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'movieRecommendationsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$movieRecommendationsHash();

  @override
  String toString() {
    return r'movieRecommendationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Movie>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Movie>> create(Ref ref) {
    final argument = this.argument as int;
    return movieRecommendations(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MovieRecommendationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$movieRecommendationsHash() =>
    r'50ecdcdcb4eafddf4e907949cf1e74d4ce2710a1';

final class MovieRecommendationsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Movie>>, int> {
  MovieRecommendationsFamily._()
    : super(
        retry: null,
        name: r'movieRecommendationsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MovieRecommendationsProvider call(int id) =>
      MovieRecommendationsProvider._(argument: id, from: this);

  @override
  String toString() => r'movieRecommendationsProvider';
}

@ProviderFor(MovieWatchlistStatus)
final movieWatchlistStatusProvider = MovieWatchlistStatusFamily._();

final class MovieWatchlistStatusProvider
    extends $AsyncNotifierProvider<MovieWatchlistStatus, bool> {
  MovieWatchlistStatusProvider._({
    required MovieWatchlistStatusFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'movieWatchlistStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$movieWatchlistStatusHash();

  @override
  String toString() {
    return r'movieWatchlistStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MovieWatchlistStatus create() => MovieWatchlistStatus();

  @override
  bool operator ==(Object other) {
    return other is MovieWatchlistStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$movieWatchlistStatusHash() =>
    r'db63d8cf5289d1c8db703a823e69f75393e901e3';

final class MovieWatchlistStatusFamily extends $Family
    with
        $ClassFamilyOverride<
          MovieWatchlistStatus,
          AsyncValue<bool>,
          bool,
          FutureOr<bool>,
          int
        > {
  MovieWatchlistStatusFamily._()
    : super(
        retry: null,
        name: r'movieWatchlistStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MovieWatchlistStatusProvider call(int id) =>
      MovieWatchlistStatusProvider._(argument: id, from: this);

  @override
  String toString() => r'movieWatchlistStatusProvider';
}

abstract class _$MovieWatchlistStatus extends $AsyncNotifier<bool> {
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
