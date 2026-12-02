import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';

class OnTheAirTvBloc extends ListBloc<Tv> {
  OnTheAirTvBloc(GetOnTheAirTv getOnTheAirTv) : super(getOnTheAirTv.execute);
}

class PopularTvBloc extends ListBloc<Tv> {
  PopularTvBloc(GetPopularTv getPopularTv) : super(getPopularTv.execute);
}

class TopRatedTvBloc extends ListBloc<Tv> {
  TopRatedTvBloc(GetTopRatedTv getTopRatedTv) : super(getTopRatedTv.execute);
}

class WatchlistTvBloc extends ListBloc<Tv> {
  WatchlistTvBloc(GetWatchlistTv getWatchlistTv)
    : super(getWatchlistTv.execute);
}
