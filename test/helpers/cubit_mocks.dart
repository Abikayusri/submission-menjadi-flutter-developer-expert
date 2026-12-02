// Async cubit methods are stubbed up front because mocktail returns null
// for unstubbed calls, which is not a valid Future.
import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/presentation/cubit/movie/movie_detail_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_list_cubits.dart';
import 'package:ditonton/presentation/cubit/movie/movie_recommendations_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_search_cubit.dart';
import 'package:ditonton/presentation/cubit/movie/movie_watchlist_status_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_detail_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_list_cubits.dart';
import 'package:ditonton/presentation/cubit/tv/tv_recommendations_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_search_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_season_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_watchlist_status_cubit.dart';
import 'package:ditonton/presentation/cubit/watchlist_status_state.dart';
import 'package:mocktail/mocktail.dart';

import '../dummy_data/dummy_objects.dart';
import '../dummy_data/dummy_tv_objects.dart';

typedef MovieListState = RequestState<List<Movie>>;
typedef TvListState = RequestState<List<Tv>>;

class MockNowPlayingMoviesCubit extends MockCubit<MovieListState>
    implements NowPlayingMoviesCubit {
  MockNowPlayingMoviesCubit() {
    when(fetch).thenAnswer((_) async {});
  }
}

class MockPopularMoviesCubit extends MockCubit<MovieListState>
    implements PopularMoviesCubit {
  MockPopularMoviesCubit() {
    when(fetch).thenAnswer((_) async {});
  }
}

class MockTopRatedMoviesCubit extends MockCubit<MovieListState>
    implements TopRatedMoviesCubit {
  MockTopRatedMoviesCubit() {
    when(fetch).thenAnswer((_) async {});
  }
}

class MockWatchlistMoviesCubit extends MockCubit<MovieListState>
    implements WatchlistMoviesCubit {
  MockWatchlistMoviesCubit() {
    when(fetch).thenAnswer((_) async {});
  }
}

class MockMovieSearchCubit extends MockCubit<MovieListState>
    implements MovieSearchCubit {
  MockMovieSearchCubit() {
    when(() => search(any())).thenAnswer((_) async {});
  }
}

class MockMovieDetailCubit extends MockCubit<RequestState<MovieDetail>>
    implements MovieDetailCubit {
  MockMovieDetailCubit() {
    when(() => fetch(any())).thenAnswer((_) async {});
  }
}

class MockMovieRecommendationsCubit extends MockCubit<MovieListState>
    implements MovieRecommendationsCubit {
  MockMovieRecommendationsCubit() {
    when(() => fetch(any())).thenAnswer((_) async {});
  }
}

class MockMovieWatchlistStatusCubit extends MockCubit<WatchlistStatusState>
    implements MovieWatchlistStatusCubit {
  MockMovieWatchlistStatusCubit() {
    registerFallbackValue(testMovieDetail);
    when(() => load(any())).thenAnswer((_) async {});
    when(() => add(any())).thenAnswer((_) async {});
    when(() => remove(any())).thenAnswer((_) async {});
  }
}

class MockOnTheAirTvCubit extends MockCubit<TvListState>
    implements OnTheAirTvCubit {
  MockOnTheAirTvCubit() {
    when(fetch).thenAnswer((_) async {});
  }
}

class MockPopularTvCubit extends MockCubit<TvListState>
    implements PopularTvCubit {
  MockPopularTvCubit() {
    when(fetch).thenAnswer((_) async {});
  }
}

class MockTopRatedTvCubit extends MockCubit<TvListState>
    implements TopRatedTvCubit {
  MockTopRatedTvCubit() {
    when(fetch).thenAnswer((_) async {});
  }
}

class MockWatchlistTvCubit extends MockCubit<TvListState>
    implements WatchlistTvCubit {
  MockWatchlistTvCubit() {
    when(fetch).thenAnswer((_) async {});
  }
}

class MockTvSearchCubit extends MockCubit<TvListState>
    implements TvSearchCubit {
  MockTvSearchCubit() {
    when(() => search(any())).thenAnswer((_) async {});
  }
}

class MockTvDetailCubit extends MockCubit<RequestState<TvDetail>>
    implements TvDetailCubit {
  MockTvDetailCubit() {
    when(() => fetch(any())).thenAnswer((_) async {});
  }
}

class MockTvRecommendationsCubit extends MockCubit<TvListState>
    implements TvRecommendationsCubit {
  MockTvRecommendationsCubit() {
    when(() => fetch(any())).thenAnswer((_) async {});
  }
}

class MockTvSeasonCubit extends MockCubit<RequestState<List<Episode>>>
    implements TvSeasonCubit {
  MockTvSeasonCubit() {
    when(() => fetch(any(), any())).thenAnswer((_) async {});
  }
}

class MockTvWatchlistStatusCubit extends MockCubit<WatchlistStatusState>
    implements TvWatchlistStatusCubit {
  MockTvWatchlistStatusCubit() {
    registerFallbackValue(testTvDetail);
    when(() => load(any())).thenAnswer((_) async {});
    when(() => add(any())).thenAnswer((_) async {});
    when(() => remove(any())).thenAnswer((_) async {});
  }
}
