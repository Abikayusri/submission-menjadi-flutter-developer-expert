import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_movie_recommendations.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class MovieRecommendationsEvent extends Equatable {
  const MovieRecommendationsEvent();

  @override
  List<Object> get props => [];
}

final class FetchMovieRecommendations extends MovieRecommendationsEvent {
  const FetchMovieRecommendations(this.id);

  final int id;

  @override
  List<Object> get props => [id];
}

class MovieRecommendationsBloc
    extends Bloc<MovieRecommendationsEvent, RequestState<List<Movie>>> {
  MovieRecommendationsBloc(this._getMovieRecommendations)
    : super(const RequestEmpty()) {
    on<FetchMovieRecommendations>((event, emit) async {
      emit(const RequestLoading());
      final result = await _getMovieRecommendations.execute(event.id);
      emit(result.toRequestState());
    });
  }

  final GetMovieRecommendations _getMovieRecommendations;
}
