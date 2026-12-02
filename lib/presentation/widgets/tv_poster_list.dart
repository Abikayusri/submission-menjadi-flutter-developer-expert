import 'package:cached_network_image/cached_network_image.dart';
import 'package:ditonton/common/constants.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:material_ui/material_ui.dart';

class TvPosterList extends StatelessWidget {
  const TvPosterList(
    this.tvList, {
    super.key,
    this.height = 200,
    this.replaceRoute = false,
  });

  final List<Tv> tvList;
  final double height;

  // Detail page shares one app-wide cubit, so a recommendation must replace
  // the current detail route instead of stacking on top of it.
  final bool replaceRoute;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: tvList.length,
        itemBuilder: (context, index) {
          final tv = tvList[index];
          return Padding(
            padding: const EdgeInsets.all(4),
            child: InkWell(
              onTap: () => replaceRoute
                  ? Navigator.pushReplacementNamed(
                      context,
                      TvDetailPage.routeName,
                      arguments: tv.id,
                    )
                  : Navigator.pushNamed(
                      context,
                      TvDetailPage.routeName,
                      arguments: tv.id,
                    ),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                child: CachedNetworkImage(
                  imageUrl: '$baseImageUrl${tv.posterPath}',
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
