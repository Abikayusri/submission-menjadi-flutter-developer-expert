import 'package:ditonton/common/either_extension.dart';
import 'package:ditonton/presentation/providers/tv_providers.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

enum TvCategory {
  onTheAir('On The Air'),
  popular('Popular'),
  topRated('Top Rated');

  const TvCategory(this.title);

  final String title;
}

class TvListPage extends ConsumerWidget {
  static const routeName = '/tv-list';

  const TvListPage({super.key, required this.category});

  final TvCategory category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = switch (category) {
      TvCategory.onTheAir => onTheAirTvProvider,
      TvCategory.popular => popularTvProvider,
      TvCategory.topRated => topRatedTvProvider,
    };
    return Scaffold(
      appBar: AppBar(title: Text('${category.title} TV Series')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: ref
            .watch(provider)
            .when(
              data: (tvList) => ListView.builder(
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
