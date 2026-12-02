import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/presentation/provider/watchlist_tv_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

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
    Future.microtask(_fetchWatchlist);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() => _fetchWatchlist();

  void _fetchWatchlist() {
    if (!mounted) return;
    context.read<WatchlistTvNotifier>().fetchWatchlistTv();
  }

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
        child: Consumer<WatchlistTvNotifier>(
          builder: (context, data, child) => switch (data.watchlistTvState) {
            RequestState.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            RequestState.loaded when data.watchlistTv.isEmpty => const Center(
              child: Text('No TV series in your watchlist yet'),
            ),
            RequestState.loaded => ListView.builder(
              itemCount: data.watchlistTv.length,
              itemBuilder: (context, index) => TvCard(data.watchlistTv[index]),
            ),
            _ => Center(
              key: const Key('error_message'),
              child: Text(data.message),
            ),
          },
        ),
      ),
    );
  }
}
