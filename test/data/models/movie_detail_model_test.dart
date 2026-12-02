import 'package:ditonton/data/models/movie_detail_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final jsonMap = {
    'adult': false,
    'backdrop_path': '/backdrop.jpg',
    'budget': 100,
    'genres': [
      {'id': 1, 'name': 'Action'},
    ],
    'homepage': 'https://example.com',
    'id': 1,
    'imdb_id': 'tt1',
    'original_language': 'en',
    'original_title': 'Original',
    'overview': 'Overview',
    'popularity': 1.5,
    'poster_path': '/poster.jpg',
    'release_date': '2020-01-01',
    'revenue': 200,
    'runtime': 120,
    'status': 'Released',
    'tagline': 'Tagline',
    'title': 'Title',
    'video': false,
    'vote_average': 7.5,
    'vote_count': 10,
  };

  test('should convert back to the same json map', () {
    final result = MovieDetailResponse.fromJson(jsonMap).toJson();

    expect(result, jsonMap);
  });
}
