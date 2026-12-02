import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

enum TvCategory {
  onTheAir('On The Air'),
  popular('Popular'),
  topRated('Top Rated');

  const TvCategory(this.title);

  final String title;
}

class TvListPage extends StatefulWidget {
  static const routeName = '/tv-list';

  const TvListPage({super.key, required this.category});

  final TvCategory category;

  @override
  State<TvListPage> createState() => _TvListPageState();
}

class _TvListPageState extends State<TvListPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      final notifier = context.read<TvListNotifier>();
      switch (widget.category) {
        case TvCategory.onTheAir:
          notifier.fetchOnTheAirTv();
        case TvCategory.popular:
          notifier.fetchPopularTv();
        case TvCategory.topRated:
          notifier.fetchTopRatedTv();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.category.title} TV Series')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Consumer<TvListNotifier>(
          builder: (context, data, child) {
            final (state, tvList) = switch (widget.category) {
              TvCategory.onTheAir => (data.onTheAirState, data.onTheAirTv),
              TvCategory.popular => (data.popularState, data.popularTv),
              TvCategory.topRated => (data.topRatedState, data.topRatedTv),
            };

            return switch (state) {
              RequestState.loading => const Center(
                child: CircularProgressIndicator(),
              ),
              RequestState.loaded => ListView.builder(
                itemCount: tvList.length,
                itemBuilder: (context, index) => TvCard(tvList[index]),
              ),
              _ => Center(
                key: const Key('error_message'),
                child: Text(data.message),
              ),
            };
          },
        ),
      ),
    );
  }
}
