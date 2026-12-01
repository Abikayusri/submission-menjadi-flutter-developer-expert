import 'package:ditonton/data/models/tv_table.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/entities/genre.dart';
import 'package:ditonton/domain/entities/season.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';

const testTv = Tv(
  id: 1399,
  name: 'Game of Thrones',
  overview: 'Seven noble families fight for control of the mythical land of Westeros.',
  posterPath: '/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
  voteAverage: 8.4,
  voteCount: 21000,
);

final testTvList = [testTv];

const testSeason = Season(
  id: 3624,
  name: 'Season 1',
  seasonNumber: 1,
  episodeCount: 10,
  overview: 'The first season of Game of Thrones.',
  posterPath: '/wgfKiqzuMrFIkU1M68DDDY8kGC1.jpg',
  voteAverage: 8.3,
);

final testTvDetail = TvDetail(
  id: 1399,
  name: 'Game of Thrones',
  overview: 'Seven noble families fight for control of the mythical land of Westeros.',
  posterPath: '/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
  voteAverage: 8.4,
  voteCount: 21000,
  firstAirDate: '2011-04-17',
  genres: [Genre(id: 18, name: 'Drama')],
  numberOfSeasons: 8,
  numberOfEpisodes: 73,
  seasons: const [testSeason],
);

const testEpisode = Episode(
  id: 63056,
  name: 'Winter Is Coming',
  episodeNumber: 1,
  overview: 'Jon Arryn, the Hand of the King, is dead.',
  stillPath: '/9hGF3WUkBf7cSjMg0cdMDHJkByd.jpg',
  airDate: '2011-04-17',
  voteAverage: 7.9,
);

final testEpisodeList = [testEpisode];

const testWatchlistTv = Tv(
  id: 1399,
  name: 'Game of Thrones',
  overview: 'Seven noble families fight for control of the mythical land of Westeros.',
  posterPath: '/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
  voteAverage: 8.4,
  voteCount: 21000,
);

const testTvTable = TvTable(
  id: 1399,
  name: 'Game of Thrones',
  overview: 'Seven noble families fight for control of the mythical land of Westeros.',
  posterPath: '/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
  voteAverage: 8.4,
  voteCount: 21000,
);

final testTvMap = {
  'id': 1399,
  'name': 'Game of Thrones',
  'overview': 'Seven noble families fight for control of the mythical land of Westeros.',
  'posterPath': '/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
  'voteAverage': 8.4,
  'voteCount': 21000,
};
