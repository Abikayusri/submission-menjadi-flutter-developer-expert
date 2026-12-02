import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv.dart';
import 'package:ditonton/presentation/cubit/list_cubit.dart';

class OnTheAirTvCubit extends ListCubit<Tv> {
  OnTheAirTvCubit(GetOnTheAirTv getOnTheAirTv) : super(getOnTheAirTv.execute);
}

class PopularTvCubit extends ListCubit<Tv> {
  PopularTvCubit(GetPopularTv getPopularTv) : super(getPopularTv.execute);
}

class TopRatedTvCubit extends ListCubit<Tv> {
  TopRatedTvCubit(GetTopRatedTv getTopRatedTv) : super(getTopRatedTv.execute);
}

class WatchlistTvCubit extends ListCubit<Tv> {
  WatchlistTvCubit(GetWatchlistTv getWatchlistTv)
    : super(getWatchlistTv.execute);
}
