import 'package:ditonton/data/datasources/db/database_helper.dart';
import 'package:ditonton/data/datasources/movie_local_data_source.dart';
import 'package:ditonton/data/datasources/movie_remote_data_source.dart';
import 'package:ditonton/data/datasources/tv_local_data_source.dart';
import 'package:ditonton/data/datasources/tv_remote_data_source.dart';
import 'package:ditonton/data/repositories/movie_repository_impl.dart';
import 'package:ditonton/data/repositories/tv_repository_impl.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';
import 'package:ditonton/domain/repositories/tv_repository.dart';
import 'package:ditonton/domain/usecases/get_movie_detail.dart';
import 'package:ditonton/domain/usecases/get_movie_recommendations.dart';
import 'package:ditonton/domain/usecases/get_now_playing_movies.dart';
import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_movies.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_movies.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_recommendations.dart';
import 'package:ditonton/domain/usecases/get_tv_season_episodes.dart';
import 'package:ditonton/domain/usecases/get_watchlist_movies.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status_tv.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/search_movies.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'injection.g.dart';

// use case

@Riverpod(keepAlive: true)
GetNowPlayingMovies getNowPlayingMovies(Ref ref) =>
    GetNowPlayingMovies(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
GetPopularMovies getPopularMovies(Ref ref) =>
    GetPopularMovies(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
GetTopRatedMovies getTopRatedMovies(Ref ref) =>
    GetTopRatedMovies(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
GetMovieDetail getMovieDetail(Ref ref) =>
    GetMovieDetail(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
GetMovieRecommendations getMovieRecommendations(Ref ref) =>
    GetMovieRecommendations(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
SearchMovies searchMovies(Ref ref) =>
    SearchMovies(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
GetWatchListStatus getWatchListStatus(Ref ref) =>
    GetWatchListStatus(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
SaveWatchlist saveWatchlist(Ref ref) =>
    SaveWatchlist(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
RemoveWatchlist removeWatchlist(Ref ref) =>
    RemoveWatchlist(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
GetWatchlistMovies getWatchlistMovies(Ref ref) =>
    GetWatchlistMovies(ref.watch(movieRepositoryProvider));

@Riverpod(keepAlive: true)
GetOnTheAirTv getOnTheAirTv(Ref ref) =>
    GetOnTheAirTv(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
GetPopularTv getPopularTv(Ref ref) =>
    GetPopularTv(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
GetTopRatedTv getTopRatedTv(Ref ref) =>
    GetTopRatedTv(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
GetTvDetail getTvDetail(Ref ref) =>
    GetTvDetail(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
GetTvRecommendations getTvRecommendations(Ref ref) =>
    GetTvRecommendations(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
GetTvSeasonEpisodes getTvSeasonEpisodes(Ref ref) =>
    GetTvSeasonEpisodes(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
SearchTv searchTv(Ref ref) => SearchTv(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
GetWatchlistStatusTv getWatchlistStatusTv(Ref ref) =>
    GetWatchlistStatusTv(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
SaveWatchlistTv saveWatchlistTv(Ref ref) =>
    SaveWatchlistTv(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
RemoveWatchlistTv removeWatchlistTv(Ref ref) =>
    RemoveWatchlistTv(ref.watch(tvRepositoryProvider));

@Riverpod(keepAlive: true)
GetWatchlistTv getWatchlistTv(Ref ref) =>
    GetWatchlistTv(ref.watch(tvRepositoryProvider));

// repository
@Riverpod(keepAlive: true)
MovieRepository movieRepository(Ref ref) => MovieRepositoryImpl(
  remoteDataSource: ref.watch(movieRemoteDataSourceProvider),
  localDataSource: ref.watch(movieLocalDataSourceProvider),
);

@Riverpod(keepAlive: true)
TvRepository tvRepository(Ref ref) => TvRepositoryImpl(
  remoteDataSource: ref.watch(tvRemoteDataSourceProvider),
  localDataSource: ref.watch(tvLocalDataSourceProvider),
);

// data sources
@Riverpod(keepAlive: true)
MovieRemoteDataSource movieRemoteDataSource(Ref ref) =>
    MovieRemoteDataSourceImpl(client: ref.watch(httpClientProvider));

@Riverpod(keepAlive: true)
MovieLocalDataSource movieLocalDataSource(Ref ref) =>
    MovieLocalDataSourceImpl(databaseHelper: ref.watch(databaseHelperProvider));

@Riverpod(keepAlive: true)
TvRemoteDataSource tvRemoteDataSource(Ref ref) =>
    TvRemoteDataSourceImpl(client: ref.watch(httpClientProvider));

@Riverpod(keepAlive: true)
TvLocalDataSource tvLocalDataSource(Ref ref) =>
    TvLocalDataSourceImpl(databaseHelper: ref.watch(databaseHelperProvider));

// helper
@Riverpod(keepAlive: true)
DatabaseHelper databaseHelper(Ref ref) => DatabaseHelper();

// external
@Riverpod(keepAlive: true)
http.Client httpClient(Ref ref) => http.Client();
