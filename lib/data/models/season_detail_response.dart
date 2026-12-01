import 'package:ditonton/data/models/episode_model.dart';
import 'package:equatable/equatable.dart';

class SeasonDetailResponse extends Equatable {
  const SeasonDetailResponse({required this.episodes});

  final List<EpisodeModel> episodes;

  factory SeasonDetailResponse.fromJson(Map<String, dynamic> json) =>
      SeasonDetailResponse(
        episodes: (json['episodes'] as List)
            .map((x) => EpisodeModel.fromJson(x))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'episodes': episodes.map((episode) => episode.toJson()).toList(),
  };

  @override
  List<Object> get props => [episodes];
}
