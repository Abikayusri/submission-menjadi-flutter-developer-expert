import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_list_blocs.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistTvPage extends StatefulWidget {
  static const routeName = '/watchlist-tv';

  const WatchlistTvPage({super.key});

  @override
  State<WatchlistTvPage> createState() => _WatchlistTvPageState();
}

class _WatchlistTvPageState extends State<WatchlistTvPage> with RouteAware {
  @override
  void initState() {
    super.initState();
    _fetchWatchlist();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() => _fetchWatchlist();

  void _fetchWatchlist() =>
      context.read<WatchlistTvBloc>().add(const FetchList());

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Watchlist TV Series')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: BlocBuilder<WatchlistTvBloc, RequestState<List<Tv>>>(
          builder: (context, state) => switch (state) {
            RequestLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            RequestLoaded(data: final tvList) when tvList.isEmpty =>
              const Center(child: Text('No TV series in your watchlist yet')),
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
