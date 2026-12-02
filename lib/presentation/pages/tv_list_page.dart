import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_list_blocs.dart';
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
  late final ListBloc<Tv> _bloc = switch (widget.category) {
    TvCategory.onTheAir => context.read<OnTheAirTvBloc>(),
    TvCategory.popular => context.read<PopularTvBloc>(),
    TvCategory.topRated => context.read<TopRatedTvBloc>(),
  };

  @override
  void initState() {
    super.initState();
    _bloc.add(const FetchList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.category.title} TV Series')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: BlocBuilder<ListBloc<Tv>, RequestState<List<Tv>>>(
          bloc: _bloc,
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
