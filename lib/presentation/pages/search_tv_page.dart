import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/provider/tv_search_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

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
                  context.read<TvSearchNotifier>().fetchTvSearch(query),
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
              child: Consumer<TvSearchNotifier>(
                builder: (context, data, child) => switch (data.state) {
                  RequestState.loading => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  RequestState.loaded when data.searchResult.isEmpty =>
                    const Center(child: Text('No TV series found')),
                  RequestState.loaded => ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: data.searchResult.length,
                    itemBuilder: (context, index) =>
                        TvCard(data.searchResult[index]),
                  ),
                  RequestState.error => Center(
                    key: const Key('error_message'),
                    child: Text(data.message),
                  ),
                  RequestState.empty => const SizedBox.shrink(),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
