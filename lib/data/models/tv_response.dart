import 'package:ditonton/data/models/tv_model.dart';
import 'package:equatable/equatable.dart';

class TvResponse extends Equatable {
  const TvResponse({required this.tvList});

  final List<TvModel> tvList;

  factory TvResponse.fromJson(Map<String, dynamic> json) => TvResponse(
    tvList: (json['results'] as List)
        .map((x) => TvModel.fromJson(x))
        .where((tv) => tv.posterPath != null)
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'results': tvList.map((tv) => tv.toJson()).toList(),
  };

  @override
  List<Object> get props => [tvList];
}
