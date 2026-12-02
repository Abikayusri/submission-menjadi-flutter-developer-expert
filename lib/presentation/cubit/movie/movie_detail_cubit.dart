import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/usecases/get_movie_detail.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieDetailCubit extends Cubit<RequestState<MovieDetail>> {
  MovieDetailCubit(this._getMovieDetail) : super(const RequestEmpty());

  final GetMovieDetail _getMovieDetail;

  Future<void> fetch(int id) async {
    emit(const RequestLoading());
    final result = await _getMovieDetail.execute(id);
    emit(result.toRequestState());
  }
}
