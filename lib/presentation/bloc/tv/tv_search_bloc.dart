import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class TvSearchEvent extends Equatable {
  const TvSearchEvent();

  @override
  List<Object> get props => [];
}

final class TvSearchSubmitted extends TvSearchEvent {
  const TvSearchSubmitted(this.query);

  final String query;

  @override
  List<Object> get props => [query];
}

class TvSearchBloc extends Bloc<TvSearchEvent, RequestState<List<Tv>>> {
  TvSearchBloc(this._searchTv) : super(const RequestEmpty()) {
    on<TvSearchSubmitted>((event, emit) async {
      emit(const RequestLoading());
      final result = await _searchTv.execute(event.query);
      emit(result.toRequestState());
    });
  }

  final SearchTv _searchTv;
}
