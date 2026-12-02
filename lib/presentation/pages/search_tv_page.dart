import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/either_extension.dart';
import 'package:ditonton/presentation/providers/tv_providers.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class SearchTvPage extends StatefulWidget {
  static const routeName = '/search-tv';

  const SearchTvPage({super.key});

  @override
  State<SearchTvPage> createState() => _SearchTvPageState();
}

class _SearchTvPageState extends State<SearchTvPage> {
  String? _query;

  @override
  Widget build(BuildContext context) {
    final query = _query;
    return Scaffold(
      appBar: AppBar(title: const Text('Search TV Series')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onSubmitted: (query) => setState(() => _query = query),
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
              child: query == null
                  ? const SizedBox.shrink()
                  : _SearchResult(query),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchResult extends ConsumerWidget {
  const _SearchResult(this.query);

  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(tvSearchResultProvider(query))
        .when(
          data: (result) => result.isEmpty
              ? const Center(child: Text('No TV series found'))
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: result.length,
                  itemBuilder: (context, index) => TvCard(result[index]),
                ),
          error: (error, stackTrace) => Center(
            key: const Key('error_message'),
            child: Text(errorMessage(error)),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
        );
  }
}
