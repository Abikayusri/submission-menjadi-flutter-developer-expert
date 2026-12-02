import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/usecases/get_movie_detail.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class MovieDetailEvent extends Equatable {
  const MovieDetailEvent();

  @override
  List<Object> get props => [];
}

final class FetchMovieDetail extends MovieDetailEvent {
  const FetchMovieDetail(this.id);

  final int id;

  @override
  List<Object> get props => [id];
}

class MovieDetailBloc
    extends Bloc<MovieDetailEvent, RequestState<MovieDetail>> {
  MovieDetailBloc(this._getMovieDetail) : super(const RequestEmpty()) {
    on<FetchMovieDetail>((event, emit) async {
      emit(const RequestLoading());
      final result = await _getMovieDetail.execute(event.id);
      emit(result.toRequestState());
    });
  }

  final GetMovieDetail _getMovieDetail;
}
