import 'package:ditonton/common/either_extension.dart';
import 'package:ditonton/presentation/providers/tv_providers.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class WatchlistTvPage extends ConsumerWidget {
  static const routeName = '/watchlist-tv';

  const WatchlistTvPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Watchlist TV Series')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: ref
            .watch(watchlistTvProvider)
            .when(
              data: (tvList) => tvList.isEmpty
                  ? const Center(
                      child: Text('No TV series in your watchlist yet'),
                    )
                  : ListView.builder(
                      itemCount: tvList.length,
                      itemBuilder: (context, index) => TvCard(tvList[index]),
                    ),
              error: (error, stackTrace) => Center(
                key: const Key('error_message'),
                child: Text(errorMessage(error)),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
      ),
    );
  }
}
