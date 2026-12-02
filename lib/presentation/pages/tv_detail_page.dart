import 'package:cached_network_image/cached_network_image.dart';
import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/either_extension.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/presentation/pages/tv_season_page.dart';
import 'package:ditonton/presentation/providers/tv_providers.dart';
import 'package:ditonton/presentation/widgets/tv_poster_list.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class TvDetailPage extends ConsumerWidget {
  static const routeName = '/tv-detail';

  const TvDetailPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: ref
          .watch(tvDetailProvider(id))
          .when(
            data: (tv) => SafeArea(child: _DetailContent(tv)),
            error: (error, stackTrace) => Center(
              key: const Key('error_message'),
              child: Text(errorMessage(error)),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
    );
  }
}

class _DetailContent extends StatelessWidget {
  const _DetailContent(this.tv);

  final TvDetail tv;

  @override
  Widget build(BuildContext context) {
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
                          _WatchlistButton(tv),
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
                          _Recommendations(tv.id),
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
}

class _Recommendations extends ConsumerWidget {
  const _Recommendations(this.id);

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(tvRecommendationsProvider(id))
        .when(
          data: (tvList) =>
              TvPosterList(tvList, height: 150, replaceRoute: true),
          error: (error, stackTrace) => Text(errorMessage(error)),
          loading: () => const Center(child: CircularProgressIndicator()),
        );
  }
}

class _WatchlistButton extends ConsumerWidget {
  const _WatchlistButton(this.tv);

  final TvDetail tv;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = tvWatchlistStatusProvider(tv.id);
    final status = ref.watch(provider);
    final isAdded = status.value ?? false;
    return FilledButton(
      // Disabled until the status is known, so a tap cannot add a duplicate.
      onPressed: !status.hasValue
          ? null
          : () async {
              final notifier = ref.read(provider.notifier);
              final result = await (isAdded
                  ? notifier.remove(tv)
                  : notifier.add(tv));
              if (!context.mounted) return;

              result.fold(
                (failure) => showDialog(
                  context: context,
                  builder: (context) =>
                      AlertDialog(content: Text(failure.message)),
                ),
                (message) =>
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(message))),
              );
            },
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
