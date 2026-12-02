import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_list_blocs.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class TopRatedMoviesPage extends StatefulWidget {
  static const routeName = '/top-rated-movie';

  const TopRatedMoviesPage({super.key});

  @override
  State<TopRatedMoviesPage> createState() => _TopRatedMoviesPageState();
}

class _TopRatedMoviesPageState extends State<TopRatedMoviesPage> {
  @override
  void initState() {
    super.initState();
    context.read<TopRatedMoviesBloc>().add(const FetchList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Top Rated Movies')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocBuilder<TopRatedMoviesBloc, RequestState<List<Movie>>>(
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
}
