import 'dart:convert';

import 'package:ditonton/common/exception.dart';
import 'package:ditonton/data/datasources/tv_remote_data_source.dart';
import 'package:ditonton/data/models/season_detail_response.dart';
import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:ditonton/data/models/tv_response.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';

import '../../../helpers/test_helper.mocks.dart';
import '../../../json_reader.dart';

void main() {
  const apiKey = TvRemoteDataSourceImpl.apiKey;
  const baseUrl = TvRemoteDataSourceImpl.baseUrl;
  const tId = 1;
  const tQuery = 'game of thrones';

  late TvRemoteDataSourceImpl dataSource;
  late MockHttpClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = TvRemoteDataSourceImpl(client: mockHttpClient);
  });

  group('get On The Air TV', () {
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv/on_the_air.json')),
    ).tvList;
    final tUrl = Uri.parse('$baseUrl/tv/on_the_air?$apiKey');

    test(
      'should return list of TvModel when the response code is 200',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl)).thenAnswer(
          (_) async =>
              http.Response(readJson('dummy_data/tv/on_the_air.json'), 200),
        );
        // act
        final result = await dataSource.getOnTheAirTv();
        // assert
        expect(result, equals(tTvList));
      },
    );

    test(
      'should throw ServerException when the response code is 404 or other',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl))
            .thenAnswer((_) async => http.Response('Not Found', 404));
        // act
        final call = dataSource.getOnTheAirTv();
        // assert
        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('get Popular TV', () {
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv/popular.json')),
    ).tvList;
    final tUrl = Uri.parse('$baseUrl/tv/popular?$apiKey');

    test(
      'should return list of TvModel when the response code is 200',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl)).thenAnswer(
          (_) async =>
              http.Response(readJson('dummy_data/tv/popular.json'), 200),
        );
        // act
        final result = await dataSource.getPopularTv();
        // assert
        expect(result, equals(tTvList));
      },
    );

    test(
      'should throw ServerException when the response code is 404 or other',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl))
            .thenAnswer((_) async => http.Response('Not Found', 404));
        // act
        final call = dataSource.getPopularTv();
        // assert
        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('get Top Rated TV', () {
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv/top_rated.json')),
    ).tvList;
    final tUrl = Uri.parse('$baseUrl/tv/top_rated?$apiKey');

    test(
      'should return list of TvModel when the response code is 200',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl)).thenAnswer(
          (_) async =>
              http.Response(readJson('dummy_data/tv/top_rated.json'), 200),
        );
        // act
        final result = await dataSource.getTopRatedTv();
        // assert
        expect(result, equals(tTvList));
      },
    );

    test(
      'should throw ServerException when the response code is 404 or other',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl))
            .thenAnswer((_) async => http.Response('Not Found', 404));
        // act
        final call = dataSource.getTopRatedTv();
        // assert
        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('get TV Recommendations', () {
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv/recommendations.json')),
    ).tvList;
    final tUrl = Uri.parse('$baseUrl/tv/$tId/recommendations?$apiKey');

    test(
      'should return list of TvModel when the response code is 200',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl)).thenAnswer(
          (_) async => http.Response(
            readJson('dummy_data/tv/recommendations.json'),
            200,
          ),
        );
        // act
        final result = await dataSource.getTvRecommendations(tId);
        // assert
        expect(result, equals(tTvList));
      },
    );

    test(
      'should throw ServerException when the response code is 404 or other',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl))
            .thenAnswer((_) async => http.Response('Not Found', 404));
        // act
        final call = dataSource.getTvRecommendations(tId);
        // assert
        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('search TV', () {
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv/search_game_of_thrones.json')),
    ).tvList;
    final tUrl = Uri.parse('$baseUrl/search/tv?$apiKey&query=game+of+thrones');

    test(
      'should return list of TvModel when the response code is 200',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl)).thenAnswer(
          (_) async => http.Response(
            readJson('dummy_data/tv/search_game_of_thrones.json'),
            200,
          ),
        );
        // act
        final result = await dataSource.searchTv(tQuery);
        // assert
        expect(result, equals(tTvList));
      },
    );

    test(
      'should throw ServerException when the response code is 404 or other',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl))
            .thenAnswer((_) async => http.Response('Not Found', 404));
        // act
        final call = dataSource.searchTv(tQuery);
        // assert
        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('get TV Detail', () {
    final tTvDetail = TvDetailResponse.fromJson(
      json.decode(readJson('dummy_data/tv/tv_detail.json')),
    );
    final tUrl = Uri.parse('$baseUrl/tv/$tId?$apiKey');

    test(
      'should return TvDetailResponse when the response code is 200',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl)).thenAnswer(
          (_) async =>
              http.Response(readJson('dummy_data/tv/tv_detail.json'), 200),
        );
        // act
        final result = await dataSource.getTvDetail(tId);
        // assert
        expect(result, equals(tTvDetail));
      },
    );

    test(
      'should throw ServerException when the response code is 404 or other',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl))
            .thenAnswer((_) async => http.Response('Not Found', 404));
        // act
        final call = dataSource.getTvDetail(tId);
        // assert
        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('get TV Season Episodes', () {
    const tSeasonNumber = 1;
    final tEpisodes = SeasonDetailResponse.fromJson(
      json.decode(readJson('dummy_data/tv/season_detail.json')),
    ).episodes;
    final tUrl = Uri.parse('$baseUrl/tv/$tId/season/$tSeasonNumber?$apiKey');

    test(
      'should return list of EpisodeModel when the response code is 200',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl)).thenAnswer(
          (_) async =>
              http.Response(readJson('dummy_data/tv/season_detail.json'), 200),
        );
        // act
        final result = await dataSource.getTvSeasonEpisodes(tId, tSeasonNumber);
        // assert
        expect(result, equals(tEpisodes));
      },
    );

    test(
      'should throw ServerException when the response code is 404 or other',
      () async {
        // arrange
        when(mockHttpClient.get(tUrl))
            .thenAnswer((_) async => http.Response('Not Found', 404));
        // act
        final call = dataSource.getTvSeasonEpisodes(tId, tSeasonNumber);
        // assert
        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });
}
