import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/presentation/bloc/watchlist_status_state.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class MovieWatchlistStatusEvent extends Equatable {
  const MovieWatchlistStatusEvent();

  @override
  List<Object> get props => [];
}

final class LoadMovieWatchlistStatus extends MovieWatchlistStatusEvent {
  const LoadMovieWatchlistStatus(this.id);

  final int id;

  @override
  List<Object> get props => [id];
}

final class AddMovieToWatchlist extends MovieWatchlistStatusEvent {
  const AddMovieToWatchlist(this.movie);

  final MovieDetail movie;

  @override
  List<Object> get props => [movie];
}

final class RemoveMovieFromWatchlist extends MovieWatchlistStatusEvent {
  const RemoveMovieFromWatchlist(this.movie);

  final MovieDetail movie;

  @override
  List<Object> get props => [movie];
}

class MovieWatchlistStatusBloc
    extends Bloc<MovieWatchlistStatusEvent, WatchlistStatusState> {
  MovieWatchlistStatusBloc({
    required this.getWatchListStatus,
    required this.saveWatchlist,
    required this.removeWatchlist,
  }) : super(const WatchlistStatusState()) {
    on<LoadMovieWatchlistStatus>((event, emit) async {
      emit(const WatchlistStatusState());
      final isAdded = await getWatchListStatus.execute(event.id);
      emit(WatchlistStatusState(isAdded: isAdded));
    });
    on<AddMovieToWatchlist>(
      (event, emit) =>
          _update(emit, saveWatchlist.execute(event.movie), event.movie.id),
    );
    on<RemoveMovieFromWatchlist>(
      (event, emit) =>
          _update(emit, removeWatchlist.execute(event.movie), event.movie.id),
    );
  }

  final GetWatchListStatus getWatchListStatus;
  final SaveWatchlist saveWatchlist;
  final RemoveWatchlist removeWatchlist;

  Future<void> _update(
    Emitter<WatchlistStatusState> emit,
    Future<Either<Failure, String>> request,
    int id,
  ) async {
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
