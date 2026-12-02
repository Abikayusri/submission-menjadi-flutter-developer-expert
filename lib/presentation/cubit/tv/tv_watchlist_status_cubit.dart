import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status_tv.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:ditonton/presentation/cubit/watchlist_status_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvWatchlistStatusCubit extends Cubit<WatchlistStatusState> {
  TvWatchlistStatusCubit({
    required this.getWatchlistStatusTv,
    required this.saveWatchlistTv,
    required this.removeWatchlistTv,
  }) : super(const WatchlistStatusState());

  final GetWatchlistStatusTv getWatchlistStatusTv;
  final SaveWatchlistTv saveWatchlistTv;
  final RemoveWatchlistTv removeWatchlistTv;

  Future<void> load(int id) async {
    emit(const WatchlistStatusState());
    final isAdded = await getWatchlistStatusTv.execute(id);
    emit(WatchlistStatusState(isAdded: isAdded));
  }

  Future<void> add(TvDetail item) =>
      _update(saveWatchlistTv.execute(item), item.id);

  Future<void> remove(TvDetail item) =>
      _update(removeWatchlistTv.execute(item), item.id);

  Future<void> _update(Future<Either<Failure, String>> request, int id) async {
    // Clear the old message first so the same message twice still notifies.
    emit(WatchlistStatusState(isAdded: state.isAdded));
    final result = await request;
    final isAdded = await getWatchlistStatusTv.execute(id);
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
