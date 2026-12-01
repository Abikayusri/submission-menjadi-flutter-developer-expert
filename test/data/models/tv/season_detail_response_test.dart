import 'dart:convert';

import 'package:ditonton/data/models/episode_model.dart';
import 'package:ditonton/data/models/season_detail_response.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../json_reader.dart';

void main() {
  const tEpisodeModel = EpisodeModel(
    id: 1,
    name: 'Episode 1',
    episodeNumber: 1,
    overview: 'Overview',
    voteAverage: 1.0,
    stillPath: '/path.jpg',
    airDate: '2011-04-17',
  );
  const tSeasonDetailResponse = SeasonDetailResponse(episodes: [tEpisodeModel]);

  test('should return a valid model from JSON', () {
    // arrange
    final Map<String, dynamic> jsonMap = json.decode(
      readJson('dummy_data/tv/season_detail.json'),
    );
    // act
    final result = SeasonDetailResponse.fromJson(jsonMap);
    // assert
    expect(result, tSeasonDetailResponse);
  });

  test('should return a JSON map containing proper data', () {
    // act
    final result = tSeasonDetailResponse.toJson();
    // assert
    expect(result, {
      'episodes': [
        {
          'id': 1,
          'name': 'Episode 1',
          'episode_number': 1,
          'overview': 'Overview',
          'vote_average': 1.0,
          'still_path': '/path.jpg',
          'air_date': '2011-04-17',
        },
      ],
    });
  });

  test('should return a valid Episode entity', () {
    expect(
      tEpisodeModel.toEntity(),
      const Episode(
        id: 1,
        name: 'Episode 1',
        episodeNumber: 1,
        overview: 'Overview',
        voteAverage: 1.0,
        stillPath: '/path.jpg',
        airDate: '2011-04-17',
      ),
    );
  });

  test('should use default values when optional fields are missing', () {
    final result = EpisodeModel.fromJson({
      'id': 1,
      'name': 'Episode 1',
      'episode_number': 1,
    });

    expect(result.overview, '');
    expect(result.voteAverage, 0);
  });
}
