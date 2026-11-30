import 'package:equatable/equatable.dart';

class Tv extends Equatable {
  const Tv({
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
