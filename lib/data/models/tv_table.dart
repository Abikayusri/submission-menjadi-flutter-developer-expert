import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:equatable/equatable.dart';

class TvTable extends Equatable {
  const TvTable({
    required this.id,
    required this.name,
    required this.overview,
    required this.posterPath,
    required this.voteAverage,
    required this.voteCount,
  });

  final int id;
  final String name;
  final String? overview;
  final String? posterPath;
  final double? voteAverage;
  final int voteCount;

  factory TvTable.fromEntity(TvDetail tv) => TvTable(
    id: tv.id,
    name: tv.name,
    overview: tv.overview,
    posterPath: tv.posterPath,
    voteAverage: tv.voteAverage,
    voteCount: tv.voteCount,
  );

  factory TvTable.fromMap(Map<String, dynamic> map) => TvTable(
    id: map['id'],
    name: map['name'],
    overview: map['overview'],
    posterPath: map['posterPath'],
    voteAverage: map['voteAverage'],
    voteCount: map['voteCount'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'overview': overview,
    'posterPath': posterPath,
    'voteAverage': voteAverage,
    'voteCount': voteCount,
  };

  Tv toEntity() => Tv(
    id: id,
    name: name,
    overview: overview,
    posterPath: posterPath,
    voteAverage: voteAverage,
    voteCount: voteCount,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    overview,
    posterPath,
    voteAverage,
    voteCount,
  ];
}
