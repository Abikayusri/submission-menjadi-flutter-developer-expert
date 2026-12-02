import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/cubit/list_cubit.dart';
import 'package:ditonton/presentation/cubit/tv/tv_list_cubits.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
  late final ListCubit<Tv> _cubit = switch (widget.category) {
    TvCategory.onTheAir => context.read<OnTheAirTvCubit>(),
    TvCategory.popular => context.read<PopularTvCubit>(),
    TvCategory.topRated => context.read<TopRatedTvCubit>(),
  };

  @override
  void initState() {
    super.initState();
    _cubit.fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.category.title} TV Series')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: BlocBuilder<ListCubit<Tv>, RequestState<List<Tv>>>(
          bloc: _cubit,
          builder: (context, state) => switch (state) {
            RequestLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            RequestLoaded(data: final tvList) => ListView.builder(
              itemCount: tvList.length,
              itemBuilder: (context, index) => TvCard(tvList[index]),
            ),
            RequestError(:final message) => Center(
              key: const Key('error_message'),
              child: Text(message),
            ),
            RequestEmpty() => const SizedBox.shrink(),
          },
        ),
      ),
    );
  }
}
