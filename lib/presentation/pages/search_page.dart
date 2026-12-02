import 'package:ditonton/common/constants.dart';
import 'package:ditonton/presentation/providers/movie_providers.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class SearchPage extends StatefulWidget {
  static const routeName = '/search';

  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String? _query;

  @override
  Widget build(BuildContext context) {
    final query = _query;
    return Scaffold(
      appBar: AppBar(title: Text('Search')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onSubmitted: (query) => setState(() => _query = query),
              decoration: InputDecoration(
                hintText: 'Search title',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.search,
            ),
            SizedBox(height: 16),
            Text('Search Result', style: kHeading6),
            Expanded(child: query == null ? Container() : _SearchResult(query)),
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
        .watch(movieSearchResultProvider(query))
        .when(
          data: (result) => ListView.builder(
            padding: const EdgeInsets.all(8),
            itemBuilder: (context, index) => MovieCard(result[index]),
            itemCount: result.length,
          ),
          error: (error, stackTrace) => Container(),
          loading: () => Center(child: CircularProgressIndicator()),
        );
  }
}
