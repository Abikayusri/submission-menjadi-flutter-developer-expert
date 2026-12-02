import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status_tv.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/watchlist_status_state.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class TvWatchlistStatusEvent extends Equatable {
  const TvWatchlistStatusEvent();

  @override
  List<Object> get props => [];
}

final class LoadTvWatchlistStatus extends TvWatchlistStatusEvent {
  const LoadTvWatchlistStatus(this.id);

  final int id;

  @override
  List<Object> get props => [id];
}

final class AddTvToWatchlist extends TvWatchlistStatusEvent {
  const AddTvToWatchlist(this.tv);

  final TvDetail tv;

  @override
  List<Object> get props => [tv];
}

final class RemoveTvFromWatchlist extends TvWatchlistStatusEvent {
  const RemoveTvFromWatchlist(this.tv);

  final TvDetail tv;

  @override
  List<Object> get props => [tv];
}

class TvWatchlistStatusBloc
    extends Bloc<TvWatchlistStatusEvent, WatchlistStatusState> {
  TvWatchlistStatusBloc({
    required this.getWatchlistStatusTv,
    required this.saveWatchlistTv,
    required this.removeWatchlistTv,
  }) : super(const WatchlistStatusState()) {
    on<LoadTvWatchlistStatus>((event, emit) async {
      emit(const WatchlistStatusState());
      final isAdded = await getWatchlistStatusTv.execute(event.id);
      emit(WatchlistStatusState(isAdded: isAdded));
    });
    on<AddTvToWatchlist>(
      (event, emit) =>
          _update(emit, saveWatchlistTv.execute(event.tv), event.tv.id),
    );
    on<RemoveTvFromWatchlist>(
      (event, emit) =>
          _update(emit, removeWatchlistTv.execute(event.tv), event.tv.id),
    );
  }

  final GetWatchlistStatusTv getWatchlistStatusTv;
  final SaveWatchlistTv saveWatchlistTv;
  final RemoveWatchlistTv removeWatchlistTv;

  Future<void> _update(
    Emitter<WatchlistStatusState> emit,
    Future<Either<Failure, String>> request,
    int id,
  ) async {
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
