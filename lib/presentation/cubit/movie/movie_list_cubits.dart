import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_now_playing_movies.dart';
import 'package:ditonton/domain/usecases/get_popular_movies.dart';
import 'package:ditonton/domain/usecases/get_top_rated_movies.dart';
import 'package:ditonton/domain/usecases/get_watchlist_movies.dart';
import 'package:ditonton/presentation/cubit/list_cubit.dart';

class NowPlayingMoviesCubit extends ListCubit<Movie> {
  NowPlayingMoviesCubit(GetNowPlayingMovies getNowPlayingMovies)
    : super(getNowPlayingMovies.execute);
}

class PopularMoviesCubit extends ListCubit<Movie> {
  PopularMoviesCubit(GetPopularMovies getPopularMovies)
    : super(getPopularMovies.execute);
}

class TopRatedMoviesCubit extends ListCubit<Movie> {
  TopRatedMoviesCubit(GetTopRatedMovies getTopRatedMovies)
    : super(getTopRatedMovies.execute);
}

class WatchlistMoviesCubit extends ListCubit<Movie> {
  WatchlistMoviesCubit(GetWatchlistMovies getWatchlistMovies)
    : super(getWatchlistMovies.execute);
}
