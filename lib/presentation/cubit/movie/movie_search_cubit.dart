import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/search_movies.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieSearchCubit extends Cubit<RequestState<List<Movie>>> {
  MovieSearchCubit(this._searchMovies) : super(const RequestEmpty());

  final SearchMovies _searchMovies;

  Future<void> search(String query) async {
    emit(const RequestLoading());
    final result = await _searchMovies.execute(query);
    emit(result.toRequestState());
  }
}
