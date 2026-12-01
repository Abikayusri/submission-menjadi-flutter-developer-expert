import 'dart:convert';

import 'package:ditonton/common/exception.dart';
import 'package:ditonton/data/models/episode_model.dart';
import 'package:ditonton/data/models/season_detail_response.dart';
import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/models/tv_response.dart';
import 'package:http/http.dart' as http;

abstract class TvRemoteDataSource {
  Future<List<TvModel>> getOnTheAirTv();
  Future<List<TvModel>> getPopularTv();
  Future<List<TvModel>> getTopRatedTv();
  Future<TvDetailResponse> getTvDetail(int id);
  Future<List<TvModel>> getTvRecommendations(int id);
  Future<List<TvModel>> searchTv(String query);
  Future<List<EpisodeModel>> getTvSeasonEpisodes(int id, int seasonNumber);
}

class TvRemoteDataSourceImpl implements TvRemoteDataSource {
  static const apiKey = 'api_key=2174d146bb9c0eab47529b2e77d6b526';
  static const baseUrl = 'https://api.themoviedb.org/3';

  final http.Client client;

  TvRemoteDataSourceImpl({required this.client});

  @override
  Future<List<TvModel>> getOnTheAirTv() => _getTvList('/tv/on_the_air');

  @override
  Future<List<TvModel>> getPopularTv() => _getTvList('/tv/popular');

  @override
  Future<List<TvModel>> getTopRatedTv() => _getTvList('/tv/top_rated');

  @override
  Future<List<TvModel>> getTvRecommendations(int id) =>
      _getTvList('/tv/$id/recommendations');

  @override
  Future<List<TvModel>> searchTv(String query) => _getTvList(
    '/search/tv',
    query: '&query=${Uri.encodeQueryComponent(query)}',
  );

  @override
  Future<TvDetailResponse> getTvDetail(int id) async {
    final body = await _get('/tv/$id');
    return TvDetailResponse.fromJson(json.decode(body));
  }

  @override
  Future<List<EpisodeModel>> getTvSeasonEpisodes(
      int id,
      int seasonNumber,
      ) async {
    final body = await _get('/tv/$id/season/$seasonNumber');
    return SeasonDetailResponse.fromJson(json.decode(body)).episodes;
  }

  Future<List<TvModel>> _getTvList(String path, {String query = ''}) async {
    final body = await _get(path, query: query);
    return TvResponse.fromJson(json.decode(body)).tvList;
  }

  Future<String> _get(String path, {String query = ''}) async {
    final response = await client.get(Uri.parse('$baseUrl$path?$apiKey$query'));

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw ServerException();
    }
  }
}