import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_list_blocs.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class WatchlistMoviesPage extends StatefulWidget {
  static const routeName = '/watchlist-movie';

  const WatchlistMoviesPage({super.key});

  @override
  State<WatchlistMoviesPage> createState() => _WatchlistMoviesPageState();
}

class _WatchlistMoviesPageState extends State<WatchlistMoviesPage>
    with RouteAware {
  @override
  void initState() {
    super.initState();
    _fetchWatchlist();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() => _fetchWatchlist();

  void _fetchWatchlist() =>
      context.read<WatchlistMoviesBloc>().add(const FetchList());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Watchlist')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocBuilder<WatchlistMoviesBloc, RequestState<List<Movie>>>(
          builder: (context, state) => switch (state) {
            RequestLoading() => Center(child: CircularProgressIndicator()),
            RequestLoaded(data: final movies) => ListView.builder(
              itemBuilder: (context, index) => MovieCard(movies[index]),
              itemCount: movies.length,
            ),
            RequestError(:final message) => Center(
              key: Key('error_message'),
              child: Text(message),
            ),
            RequestEmpty() => SizedBox.shrink(),
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }
}
