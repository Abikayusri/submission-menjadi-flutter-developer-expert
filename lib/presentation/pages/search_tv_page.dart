import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/tv/tv_search_bloc.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchTvPage extends StatelessWidget {
  static const routeName = '/search-tv';

  const SearchTvPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search TV Series')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onSubmitted: (query) =>
                  context.read<TvSearchBloc>().add(TvSearchSubmitted(query)),
              decoration: const InputDecoration(
                hintText: 'Search title',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.search,
            ),
            const SizedBox(height: 16),
            Text('Search Result', style: kHeading6),
            Expanded(
              child: BlocBuilder<TvSearchBloc, RequestState<List<Tv>>>(
                builder: (context, state) => switch (state) {
                  RequestLoading() => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  RequestLoaded(data: final result) when result.isEmpty =>
                    const Center(child: Text('No TV series found')),
                  RequestLoaded(data: final result) => ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: result.length,
                    itemBuilder: (context, index) => TvCard(result[index]),
                  ),
                  RequestError(:final message) => Center(
                    key: const Key('error_message'),
                    child: Text(message),
                  ),
                  RequestEmpty() => const SizedBox.shrink(),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
