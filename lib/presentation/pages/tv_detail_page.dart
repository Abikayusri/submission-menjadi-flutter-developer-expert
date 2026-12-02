import 'package:cached_network_image/cached_network_image.dart';
import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/presentation/pages/tv_season_page.dart';
import 'package:ditonton/presentation/provider/tv_detail_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_poster_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';

class TvDetailPage extends StatefulWidget {
  static const routeName = '/tv-detail';

  const TvDetailPage({super.key, required this.id});

  final int id;

  @override
  State<TvDetailPage> createState() => _TvDetailPageState();
}

class _TvDetailPageState extends State<TvDetailPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      context.read<TvDetailNotifier>()
        ..fetchTvDetail(widget.id)
        ..loadWatchlistStatus(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<TvDetailNotifier>(
        builder: (context, provider, child) => switch (provider.tvState) {
          RequestState.loading => const Center(
            child: CircularProgressIndicator(),
          ),
          RequestState.loaded => SafeArea(child: _DetailContent(provider)),
          _ => Center(
            key: const Key('error_message'),
            child: Text(provider.message),
          ),
        },
      ),
    );
  }
}

class _DetailContent extends StatelessWidget {
  const _DetailContent(this.provider);

  final TvDetailNotifier provider;

  @override
  Widget build(BuildContext context) {
    final tv = provider.tv;

    return Stack(
      children: [
        CachedNetworkImage(
          imageUrl: '$baseImageUrl${tv.posterPath}',
          width: MediaQuery.sizeOf(context).width,
          placeholder: (context, url) =>
              const Center(child: CircularProgressIndicator()),
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
        Container(
          margin: const EdgeInsets.only(top: 56),
          child: DraggableScrollableSheet(
            minChildSize: 0.25,
            builder: (context, scrollController) => Container(
              decoration: const BoxDecoration(
                color: kRichBlack,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 16),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(tv.name, style: kHeading5),
                          _WatchlistButton(
                            tv: tv,
                            isAdded: provider.isAddedToWatchlist,
                          ),
                          Text(tv.genres.map((genre) => genre.name).join(', ')),
                          Text(
                            '${tv.numberOfSeasons} Seasons • '
                            '${tv.numberOfEpisodes} Episodes',
                          ),
                          Row(
                            children: [
                              RatingBarIndicator(
                                rating: tv.voteAverage / 2,
                                itemCount: 5,
                                itemSize: 24,
                                itemBuilder: (context, index) => const Icon(
                                  Icons.star,
                                  color: kMikadoYellow,
                                ),
                              ),
                              Text('${tv.voteAverage}'),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text('Overview', style: kHeading6),
                          Text(tv.overview.isEmpty ? '-' : tv.overview),
                          const SizedBox(height: 16),
                          Text('Seasons', style: kHeading6),
                          _SeasonList(tv),
                          const SizedBox(height: 16),
                          Text('Recommendations', style: kHeading6),
                          _buildRecommendations(),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Container(color: Colors.white, height: 4, width: 48),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundColor: kRichBlack,
            foregroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendations() {
    return switch (provider.recommendationState) {
      RequestState.loading => const Center(child: CircularProgressIndicator()),
      RequestState.error => Text(provider.message),
      RequestState.loaded => TvPosterList(
        provider.recommendations,
        height: 150,
        replaceRoute: true,
      ),
      RequestState.empty => const SizedBox.shrink(),
    };
  }
}

class _WatchlistButton extends StatelessWidget {
  const _WatchlistButton({required this.tv, required this.isAdded});

  final TvDetail tv;
  final bool isAdded;

  Future<void> _onPressed(BuildContext context) async {
    final notifier = context.read<TvDetailNotifier>();
    if (isAdded) {
      await notifier.removeFromWatchlist(tv);
    } else {
      await notifier.addWatchlist(tv);
    }
    if (!context.mounted) return;

    final message = notifier.watchlistMessage;
    final isSuccess =
        message == TvDetailNotifier.watchlistAddSuccessMessage ||
        message == TvDetailNotifier.watchlistRemoveSuccessMessage;

    if (isSuccess) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(content: Text(message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: () => _onPressed(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(isAdded ? Icons.check : Icons.add),
          const Text('Watchlist'),
        ],
      ),
    );
  }
}

class _SeasonList extends StatelessWidget {
  const _SeasonList(this.tv);

  final TvDetail tv;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: tv.seasons.length,
        itemBuilder: (context, index) {
          final season = tv.seasons[index];
          return Padding(
            padding: const EdgeInsets.all(4),
            child: InkWell(
              onTap: () => Navigator.pushNamed(
                context,
                TvSeasonPage.routeName,
                arguments: (tvId: tv.id, season: season),
              ),
              child: SizedBox(
                width: 100,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(8),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: '$baseImageUrl${season.posterPath}',
                          width: 100,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              const Center(child: CircularProgressIndicator()),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      season.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text('${season.episodeCount} Episodes'),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
