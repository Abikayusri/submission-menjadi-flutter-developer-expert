import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_list_blocs.dart';
import 'package:ditonton/presentation/bloc/movie/movie_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_search_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_watchlist_status_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_list_blocs.dart';
import 'package:ditonton/presentation/bloc/tv/tv_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_search_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_season_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_watchlist_status_bloc.dart';
import 'package:ditonton/presentation/bloc/watchlist_status_state.dart';

typedef MovieListState = RequestState<List<Movie>>;
typedef TvListState = RequestState<List<Tv>>;

class MockNowPlayingMoviesBloc extends MockBloc<ListEvent, MovieListState>
    implements NowPlayingMoviesBloc {}

class MockPopularMoviesBloc extends MockBloc<ListEvent, MovieListState>
    implements PopularMoviesBloc {}

class MockTopRatedMoviesBloc extends MockBloc<ListEvent, MovieListState>
    implements TopRatedMoviesBloc {}

class MockWatchlistMoviesBloc extends MockBloc<ListEvent, MovieListState>
    implements WatchlistMoviesBloc {}

class MockMovieSearchBloc extends MockBloc<MovieSearchEvent, MovieListState>
    implements MovieSearchBloc {}

class MockMovieDetailBloc
    extends MockBloc<MovieDetailEvent, RequestState<MovieDetail>>
    implements MovieDetailBloc {}

class MockMovieRecommendationsBloc
    extends MockBloc<MovieRecommendationsEvent, MovieListState>
    implements MovieRecommendationsBloc {}

class MockMovieWatchlistStatusBloc
    extends MockBloc<MovieWatchlistStatusEvent, WatchlistStatusState>
    implements MovieWatchlistStatusBloc {}

class MockOnTheAirTvBloc extends MockBloc<ListEvent, TvListState>
    implements OnTheAirTvBloc {}

class MockPopularTvBloc extends MockBloc<ListEvent, TvListState>
    implements PopularTvBloc {}

class MockTopRatedTvBloc extends MockBloc<ListEvent, TvListState>
    implements TopRatedTvBloc {}

class MockWatchlistTvBloc extends MockBloc<ListEvent, TvListState>
    implements WatchlistTvBloc {}

class MockTvSearchBloc extends MockBloc<TvSearchEvent, TvListState>
    implements TvSearchBloc {}

class MockTvDetailBloc extends MockBloc<TvDetailEvent, RequestState<TvDetail>>
    implements TvDetailBloc {}

class MockTvRecommendationsBloc
    extends MockBloc<TvRecommendationsEvent, TvListState>
    implements TvRecommendationsBloc {}

class MockTvSeasonBloc
    extends MockBloc<TvSeasonEvent, RequestState<List<Episode>>>
    implements TvSeasonBloc {}

class MockTvWatchlistStatusBloc
    extends MockBloc<TvWatchlistStatusEvent, WatchlistStatusState>
    implements TvWatchlistStatusBloc {}
