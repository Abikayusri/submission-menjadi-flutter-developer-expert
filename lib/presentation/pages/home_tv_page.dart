import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/search_tv_page.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:ditonton/presentation/cubit/list_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_list_cubits.dart';
import 'package:ditonton/presentation/widgets/tv_poster_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
    context.read<OnTheAirTvCubit>().fetch();
    context.read<PopularTvCubit>().fetch();
    context.read<TopRatedTvCubit>().fetch();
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _SubHeading(category: TvCategory.onTheAir),
              _TvSection<OnTheAirTvCubit>(),
              _SubHeading(category: TvCategory.popular),
              _TvSection<PopularTvCubit>(),
              _SubHeading(category: TvCategory.topRated),
              _TvSection<TopRatedTvCubit>(),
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

class _TvSection<B extends ListCubit<Tv>> extends StatelessWidget {
  const _TvSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<B, RequestState<List<Tv>>>(
      builder: (context, state) => switch (state) {
        RequestLoading() => const Center(child: CircularProgressIndicator()),
        RequestLoaded(data: final tvList) => TvPosterList(tvList),
        _ => const Text('Failed'),
      },
    );
  }
}
