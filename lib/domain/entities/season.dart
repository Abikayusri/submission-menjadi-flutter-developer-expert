import 'package:equatable/equatable.dart';

class Season extends Equatable {
  const Season({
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
