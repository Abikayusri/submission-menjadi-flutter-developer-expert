import 'package:equatable/equatable.dart';

class Episode extends Equatable {
  const Episode({
    required this.id,
    required this.name,
    required this.episodeNumber,
    required this.overview,
    required this.voteAverage,
    this.stillPath,
    this.airDate,
  });

  final int id;
  final String name;
  final int episodeNumber;
  final String overview;
  final double voteAverage;
  final String? stillPath;
  final String? airDate;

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
