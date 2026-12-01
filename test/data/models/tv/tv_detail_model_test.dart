import 'dart:convert';

import 'package:ditonton/data/models/genre_model.dart';
import 'package:ditonton/data/models/season_model.dart';
import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:ditonton/domain/entities/genre.dart';
import 'package:ditonton/domain/entities/season.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../json_reader.dart';

void main() {
  final tTvDetailResponse = TvDetailResponse(
    id: 1,
    name: 'Name',
    overview: 'Overview',
    posterPath: '/path.jpg',
    voteAverage: 1.0,
    voteCount: 1,
    genres: [GenreModel(id: 1, name: 'Drama')],
    numberOfSeasons: 1,
    numberOfEpisodes: 10,
    seasons: const [
      SeasonModel(
        id: 1,
        name: 'Season 1',
        seasonNumber: 1,
        episodeCount: 10,
        overview: 'Overview',
        posterPath: '/path.jpg',
        voteAverage: 1.0,
      ),
    ],
    firstAirDate: '2011-04-17',
  );

  test('should return a valid model from JSON', () {
    // arrange
    final Map<String, dynamic> jsonMap = json.decode(
      readJson('dummy_data/tv/tv_detail.json'),
    );
    // act
    final result = TvDetailResponse.fromJson(jsonMap);
    // assert
    expect(result, tTvDetailResponse);
  });

  test('should return a JSON map containing proper data', () {
    // act
    final result = tTvDetailResponse.toJson();
    // assert
    expect(result, {
      'id': 1,
      'name': 'Name',
      'overview': 'Overview',
      'poster_path': '/path.jpg',
      'vote_average': 1.0,
      'vote_count': 1,
      'genres': [
        {'id': 1, 'name': 'Drama'},
      ],
      'number_of_seasons': 1,
      'number_of_episodes': 10,
      'seasons': [
        {
          'id': 1,
          'name': 'Season 1',
          'season_number': 1,
          'episode_count': 10,
          'overview': 'Overview',
          'poster_path': '/path.jpg',
          'vote_average': 1.0,
        },
      ],
      'first_air_date': '2011-04-17',
    });
  });

  test('should return a valid TvDetail entity', () {
    // act
    final result = tTvDetailResponse.toEntity();
    // assert
    expect(
      result,
      TvDetail(
        id: 1,
        name: 'Name',
        overview: 'Overview',
        posterPath: '/path.jpg',
        voteAverage: 1.0,
        voteCount: 1,
        genres: [Genre(id: 1, name: 'Drama')],
        numberOfSeasons: 1,
        numberOfEpisodes: 10,
        seasons: const [
          Season(
            id: 1,
            name: 'Season 1',
            seasonNumber: 1,
            episodeCount: 10,
            overview: 'Overview',
            posterPath: '/path.jpg',
            voteAverage: 1.0,
          ),
        ],
        firstAirDate: '2011-04-17',
      ),
    );
  });

  test('should use default values when optional fields are missing', () {
    final result = TvDetailResponse.fromJson({
      'id': 1,
      'name': 'Name',
      'vote_average': 1,
      'vote_count': 1,
      'genres': [],
      'seasons': [
        {'id': 1, 'name': 'Season 1', 'season_number': 1},
      ],
    });

    expect(result.overview, '');
    expect(result.numberOfSeasons, 0);
    expect(result.numberOfEpisodes, 0);
    expect(result.seasons.first.episodeCount, 0);
  });
}
