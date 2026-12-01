import 'package:ditonton/data/models/genre_model.dart';
import 'package:ditonton/data/models/season_model.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:equatable/equatable.dart';

class TvDetailResponse extends Equatable {
  const TvDetailResponse({
    required this.id,
    required this.name,
    required this.overview,
    required this.posterPath,
    required this.voteAverage,
    required this.voteCount,
    required this.genres,
    required this.numberOfSeasons,
    required this.numberOfEpisodes,
    required this.seasons,
    required this.firstAirDate,
  });

  final int id;
  final String name;
  final String overview;
  final String? posterPath;
  final double voteAverage;
  final int voteCount;
  final List<GenreModel> genres;
  final int numberOfSeasons;
  final int numberOfEpisodes;
  final List<SeasonModel> seasons;
  final String? firstAirDate;

  factory TvDetailResponse.fromJson(Map<String, dynamic> json) =>
      TvDetailResponse(
        id: json['id'],
        name: json['name'],
        overview: json['overview'] ?? '',
        posterPath: json['poster_path'],
        voteAverage: (json['vote_average'] as num).toDouble(),
        voteCount: json['vote_count'],
        genres: (json['genres'] as List)
            .map((x) => GenreModel.fromJson(x))
            .toList(),
        numberOfSeasons: json['number_of_seasons'] ?? 0,
        numberOfEpisodes: json['number_of_episodes'] ?? 0,
        seasons: (json['seasons'] as List)
            .map((x) => SeasonModel.fromJson(x))
            .toList(),
        firstAirDate: json['first_air_date'],
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'overview': overview,
    'poster_path': posterPath,
    'vote_average': voteAverage,
    'vote_count': voteCount,
    'genres': genres.map((genre) => genre.toJson()).toList(),
    'number_of_seasons': numberOfSeasons,
    'number_of_episodes': numberOfEpisodes,
    'seasons': seasons.map((season) => season.toJson()).toList(),
    'first_air_date': firstAirDate,
  };

  TvDetail toEntity() => TvDetail(
    id: id,
    name: name,
    overview: overview,
    posterPath: posterPath,
    voteAverage: voteAverage,
    voteCount: voteCount,
    genres: genres.map((genre) => genre.toEntity()).toList(),
    numberOfSeasons: numberOfSeasons,
    numberOfEpisodes: numberOfEpisodes,
    seasons: seasons.map((season) => season.toEntity()).toList(),
    firstAirDate: firstAirDate,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    overview,
    posterPath,
    voteAverage,
    voteCount,
    genres,
    numberOfSeasons,
    numberOfEpisodes,
    seasons,
    firstAirDate,
  ];
}
