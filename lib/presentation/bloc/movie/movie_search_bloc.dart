import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/search_movies.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class MovieSearchEvent extends Equatable {
  const MovieSearchEvent();

  @override
  List<Object> get props => [];
}

final class MovieSearchSubmitted extends MovieSearchEvent {
  const MovieSearchSubmitted(this.query);

  final String query;

  @override
  List<Object> get props => [query];
}

class MovieSearchBloc
    extends Bloc<MovieSearchEvent, RequestState<List<Movie>>> {
  MovieSearchBloc(this._searchMovies) : super(const RequestEmpty()) {
    on<MovieSearchSubmitted>((event, emit) async {
      emit(const RequestLoading());
      final result = await _searchMovies.execute(event.query);
      emit(result.toRequestState());
    });
  }

  final SearchMovies _searchMovies;
}
