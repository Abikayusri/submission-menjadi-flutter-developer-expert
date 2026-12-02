import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvDetailCubit extends Cubit<RequestState<TvDetail>> {
  TvDetailCubit(this._getTvDetail) : super(const RequestEmpty());

  final GetTvDetail _getTvDetail;

  Future<void> fetch(int id) async {
    emit(const RequestLoading());
    final result = await _getTvDetail.execute(id);
    emit(result.toRequestState());
  }
}
