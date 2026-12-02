import 'package:ditonton/common/either_extension.dart';
import 'package:ditonton/presentation/providers/movie_providers.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class WatchlistMoviesPage extends ConsumerWidget {
  static const routeName = '/watchlist-movie';

  const WatchlistMoviesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('Watchlist')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ref
            .watch(watchlistMoviesProvider)
            .when(
              data: (movies) => ListView.builder(
                itemBuilder: (context, index) => MovieCard(movies[index]),
                itemCount: movies.length,
              ),
              error: (error, stackTrace) => Center(
                key: Key('error_message'),
                child: Text(errorMessage(error)),
              ),
              loading: () => Center(child: CircularProgressIndicator()),
            ),
      ),
    );
  }
}
