import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/search_tv_page.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_poster_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeTvPage extends StatefulWidget {
  static const routeName = '/home-tv';

  const HomeTvPage({super.key});

  @override
  State<HomeTvPage> createState() => _HomeTvPageState();
}

class _HomeTvPageState extends State<HomeTvPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      context.read<TvListNotifier>()
        ..fetchOnTheAirTv()
        ..fetchPopularTv()
        ..fetchTopRatedTv();
    });
  }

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
          child: Consumer<TvListNotifier>(
            builder: (context, data, child) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SubHeading(category: TvCategory.onTheAir),
                _TvSection(state: data.onTheAirState, tvList: data.onTheAirTv),
                _SubHeading(category: TvCategory.popular),
                _TvSection(state: data.popularState, tvList: data.popularTv),
                _SubHeading(category: TvCategory.topRated),
                _TvSection(state: data.topRatedState, tvList: data.topRatedTv),
              ],
            ),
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

class _TvSection extends StatelessWidget {
  const _TvSection({required this.state, required this.tvList});

  final RequestState state;
  final List<Tv> tvList;

  @override
  Widget build(BuildContext context) {
    return switch (state) {
      RequestState.loading => const Center(child: CircularProgressIndicator()),
      RequestState.loaded => TvPosterList(tvList),
      _ => const Text('Failed'),
    };
  }
}
