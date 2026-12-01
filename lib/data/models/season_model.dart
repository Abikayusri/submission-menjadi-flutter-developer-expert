import 'package:ditonton/domain/entities/season.dart';
import 'package:equatable/equatable.dart';

class SeasonModel extends Equatable {
  const SeasonModel({
    required this.id,
    required this.name,
    required this.seasonNumber,
    required this.episodeCount,
    required this.overview,
    required this.posterPath,
    required this.voteAverage,
  });

  final int id;
  final String name;
  final int seasonNumber;
  final int episodeCount;
  final String? overview;
  final String? posterPath;
  final double? voteAverage;

  factory SeasonModel.fromJson(Map<String, dynamic> json) => SeasonModel(
    id: json['id'],
    name: json['name'],
    seasonNumber: json['season_number'],
    episodeCount: json['episode_count'] ?? 0,
    overview: json['overview'],
    posterPath: json['poster_path'],
    voteAverage: (json['vote_average'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'season_number': seasonNumber,
    'episode_count': episodeCount,
    'overview': overview,
    'poster_path': posterPath,
    'vote_average': voteAverage,
  };

  Season toEntity() => Season(
    id: id,
    name: name,
    seasonNumber: seasonNumber,
    episodeCount: episodeCount,
    overview: overview,
    posterPath: posterPath,
    voteAverage: voteAverage,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    seasonNumber,
    episodeCount,
    overview,
    posterPath,
    voteAverage,
  ];
}
