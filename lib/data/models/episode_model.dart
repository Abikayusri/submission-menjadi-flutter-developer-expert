import 'package:ditonton/domain/entities/episode.dart';
import 'package:equatable/equatable.dart';

class EpisodeModel extends Equatable {
  const EpisodeModel({
    required this.id,
    required this.name,
    required this.episodeNumber,
    required this.overview,
    required this.voteAverage,
    required this.stillPath,
    required this.airDate,
  });

  final int id;
  final String name;
  final int episodeNumber;
  final String overview;
  final double voteAverage;
  final String? stillPath;
  final String? airDate;

  factory EpisodeModel.fromJson(Map<String, dynamic> json) => EpisodeModel(
    id: json['id'],
    name: json['name'],
    episodeNumber: json['episode_number'],
    overview: json['overview'] ?? '',
    voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0,
    stillPath: json['still_path'],
    airDate: json['air_date'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'episode_number': episodeNumber,
    'overview': overview,
    'vote_average': voteAverage,
    'still_path': stillPath,
    'air_date': airDate,
  };

  Episode toEntity() => Episode(
    id: id,
    name: name,
    episodeNumber: episodeNumber,
    overview: overview,
    voteAverage: voteAverage,
    stillPath: stillPath,
    airDate: airDate,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    episodeNumber,
    overview,
    voteAverage,
    stillPath,
    airDate,
  ];
}
