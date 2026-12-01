import 'package:ditonton/domain/repositories/tv_repository.dart';

class GetWatchlistStatusTv {
  final TvRepository repository;

  GetWatchlistStatusTv(this.repository);

  Future<bool> execute(int id) {
    return repository.isAddedToWatchList(id);
  }
}
