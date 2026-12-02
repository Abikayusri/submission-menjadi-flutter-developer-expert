import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvSearchCubit extends Cubit<RequestState<List<Tv>>> {
  TvSearchCubit(this._searchTv) : super(const RequestEmpty());

  final SearchTv _searchTv;

  Future<void> search(String query) async {
    emit(const RequestLoading());
    final result = await _searchTv.execute(query);
    emit(result.toRequestState());
  }
}
