import 'package:ditonton/common/constants.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/search_tv_page.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:ditonton/presentation/providers/tv_providers.dart';
import 'package:ditonton/presentation/widgets/tv_poster_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

class HomeTvPage extends StatelessWidget {
  static const routeName = '/home-tv';

  const HomeTvPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TV Series'),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, SearchTvPage.routeName),
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SubHeading(category: TvCategory.onTheAir),
              _TvSection(onTheAirTvProvider),
              const _SubHeading(category: TvCategory.popular),
              _TvSection(popularTvProvider),
              const _SubHeading(category: TvCategory.topRated),
              _TvSection(topRatedTvProvider),
            ],
          ),
        ),
      ),
    );
  }
}

class _SubHeading extends StatelessWidget {
  const _SubHeading({required this.category});

  final TvCategory category;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(category.title, style: kHeading6),
        InkWell(
          onTap: () => Navigator.pushNamed(
            context,
            TvListPage.routeName,
            arguments: category,
          ),
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: Row(
              children: [Text('See More'), Icon(Icons.arrow_forward_ios)],
            ),
          ),
        ),
      ],
    );
  }
}

class _TvSection extends ConsumerWidget {
  const _TvSection(this.provider);

  final ProviderListenable<AsyncValue<List<Tv>>> provider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(provider)
        .when(
          data: TvPosterList.new,
          error: (error, stackTrace) => const Text('Failed'),
          loading: () => const Center(child: CircularProgressIndicator()),
        );
  }
}
