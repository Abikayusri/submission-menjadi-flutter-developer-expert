import 'package:cached_network_image/cached_network_image.dart';
import 'package:ditonton/common/constants.dart';
import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/episode.dart';
import 'package:ditonton/domain/entities/season.dart';
import 'package:ditonton/presentation/bloc/tv/tv_season_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvSeasonPage extends StatefulWidget {
  static const routeName = '/tv-season';

  const TvSeasonPage({super.key, required this.tvId, required this.season});

  final int tvId;
  final Season season;

  @override
  State<TvSeasonPage> createState() => _TvSeasonPageState();
}

class _TvSeasonPageState extends State<TvSeasonPage> {
  @override
  void initState() {
    super.initState();
    context.read<TvSeasonBloc>().add(
      FetchTvSeasonEpisodes(
        tvId: widget.tvId,
        seasonNumber: widget.season.seasonNumber,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.season.name)),
      body: BlocBuilder<TvSeasonBloc, RequestState<List<Episode>>>(
        builder: (context, state) => switch (state) {
          RequestLoading() => const Center(child: CircularProgressIndicator()),
          RequestLoaded(data: final episodes) => ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: episodes.length,
            itemBuilder: (context, index) => _EpisodeTile(episodes[index]),
          ),
          RequestError(:final message) => Center(
            key: const Key('error_message'),
            child: Text(message),
          ),
          RequestEmpty() => const SizedBox.shrink(),
        },
      ),
    );
  }
}

class _EpisodeTile extends StatelessWidget {
  const _EpisodeTile(this.episode);

  final Episode episode;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(8)),
              child: CachedNetworkImage(
                imageUrl: '$baseImageUrl${episode.stillPath}',
                width: 120,
                height: 68,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${episode.episodeNumber}. ${episode.name}',
                    style: kSubtitle,
                  ),
                  if (episode.airDate != null) Text(episode.airDate!),
                  const SizedBox(height: 4),
                  Text(
                    episode.overview.isEmpty ? '-' : episode.overview,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
