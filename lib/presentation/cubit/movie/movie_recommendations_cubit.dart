import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_movie_recommendations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieRecommendationsCubit extends Cubit<RequestState<List<Movie>>> {
  MovieRecommendationsCubit(this._getMovieRecommendations)
    : super(const RequestEmpty());

  final GetMovieRecommendations _getMovieRecommendations;

  Future<void> fetch(int id) async {
    emit(const RequestLoading());
    final result = await _getMovieRecommendations.execute(id);
    emit(result.toRequestState());
  }
}
