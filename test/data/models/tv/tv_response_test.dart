import 'dart:convert';

import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/models/tv_response.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../json_reader.dart';

void main() {
  const tTvModel = TvModel(
    id: 1,
    name: 'Name',
    overview: 'Overview',
    posterPath: '/path.jpg',
    voteAverage: 1.0,
    voteCount: 1,
  );
  const tTvResponse = TvResponse(tvList: [tTvModel]);

  test('should be a subclass of Tv entity when converted', () {
    const tTv = Tv(
      id: 1,
      name: 'Name',
      overview: 'Overview',
      posterPath: '/path.jpg',
      voteAverage: 1.0,
      voteCount: 1,
    );

    expect(tTvModel.toEntity(), tTv);
  });

  group('fromJson', () {
    test(
      'should return a valid model and skip tv without poster from JSON',
      () {
        // arrange
        final Map<String, dynamic> jsonMap = json.decode(
          readJson('dummy_data/tv/popular.json'),
        );
        // act
        final result = TvResponse.fromJson(jsonMap);
        // assert
        expect(result, tTvResponse);
      },
    );

    test('should fall back to zero vote count when it is missing', () {
      final result = TvModel.fromJson({'id': 1, 'name': 'Name'});

      expect(result.voteCount, 0);
      expect(result.voteAverage, null);
    });
  });

  group('toJson', () {
    test('should return a JSON map containing proper data', () {
      // act
      final result = tTvResponse.toJson();
      // assert
      final expectedJsonMap = {
        'results': [
          {
            'id': 1,
            'name': 'Name',
            'overview': 'Overview',
            'poster_path': '/path.jpg',
            'vote_average': 1.0,
            'vote_count': 1,
          },
        ],
      };
      expect(result, expectedJsonMap);
    });
  });
}
