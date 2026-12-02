import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_tv_recommendations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvRecommendationsCubit extends Cubit<RequestState<List<Tv>>> {
  TvRecommendationsCubit(this._getTvRecommendations)
    : super(const RequestEmpty());

  final GetTvRecommendations _getTvRecommendations;

  Future<void> fetch(int id) async {
    emit(const RequestLoading());
    final result = await _getTvRecommendations.execute(id);
    emit(result.toRequestState());
  }
}
