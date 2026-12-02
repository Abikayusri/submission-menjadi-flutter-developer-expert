import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_now_playing_movies.dart';
import 'package:ditonton/domain/usecases/get_popular_movies.dart';
import 'package:ditonton/domain/usecases/get_top_rated_movies.dart';
import 'package:ditonton/domain/usecases/get_watchlist_movies.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';

class NowPlayingMoviesBloc extends ListBloc<Movie> {
  NowPlayingMoviesBloc(GetNowPlayingMovies getNowPlayingMovies)
    : super(getNowPlayingMovies.execute);
}

class PopularMoviesBloc extends ListBloc<Movie> {
  PopularMoviesBloc(GetPopularMovies getPopularMovies)
    : super(getPopularMovies.execute);
}

class TopRatedMoviesBloc extends ListBloc<Movie> {
  TopRatedMoviesBloc(GetTopRatedMovies getTopRatedMovies)
    : super(getTopRatedMovies.execute);
}

class WatchlistMoviesBloc extends ListBloc<Movie> {
  WatchlistMoviesBloc(GetWatchlistMovies getWatchlistMovies)
    : super(getWatchlistMovies.execute);
}
