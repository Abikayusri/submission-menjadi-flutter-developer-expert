import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/presentation/cubit/watchlist_status_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieWatchlistStatusCubit extends Cubit<WatchlistStatusState> {
  MovieWatchlistStatusCubit({
    required this.getWatchListStatus,
    required this.saveWatchlist,
    required this.removeWatchlist,
  }) : super(const WatchlistStatusState());

  final GetWatchListStatus getWatchListStatus;
  final SaveWatchlist saveWatchlist;
  final RemoveWatchlist removeWatchlist;

  Future<void> load(int id) async {
    emit(const WatchlistStatusState());
    final isAdded = await getWatchListStatus.execute(id);
    emit(WatchlistStatusState(isAdded: isAdded));
  }

  Future<void> add(MovieDetail item) =>
      _update(saveWatchlist.execute(item), item.id);

  Future<void> remove(MovieDetail item) =>
      _update(removeWatchlist.execute(item), item.id);

  Future<void> _update(Future<Either<Failure, String>> request, int id) async {
    // Clear the old message first so the same message twice still notifies.
    emit(WatchlistStatusState(isAdded: state.isAdded));
    final result = await request;
    final isAdded = await getWatchListStatus.execute(id);
    emit(
      result.fold(
        (failure) => WatchlistStatusState(
          isAdded: isAdded,
          message: failure.message,
          isFailure: true,
        ),
        (message) => WatchlistStatusState(isAdded: isAdded, message: message),
      ),
    );
  }
}
