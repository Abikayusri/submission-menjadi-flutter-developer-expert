import 'package:ditonton/common/constants.dart';
import 'package:ditonton/domain/entities/season.dart';
import 'package:ditonton/presentation/pages/about_page.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:ditonton/presentation/pages/home_movie_page.dart';
import 'package:ditonton/presentation/pages/popular_movies_page.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/pages/top_rated_movies_page.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/pages/search_tv_page.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:ditonton/presentation/pages/tv_season_page.dart';
import 'package:ditonton/presentation/pages/watchlist_tv_page.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    ProviderScope(
      // Show failures right away instead of retrying them in the background.
      retry: (retryCount, error) => null,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData.dark().copyWith(
        colorScheme: kColorScheme,
        primaryColor: kRichBlack,
        scaffoldBackgroundColor: kRichBlack,
        textTheme: kTextTheme,
        drawerTheme: kDrawerTheme,
      ),
      home: HomeMoviePage(),
      onGenerateRoute: (RouteSettings settings) {
        switch (settings.name) {
          case '/home':
            return MaterialPageRoute(builder: (_) => HomeMoviePage());
          case PopularMoviesPage.routeName:
            return CupertinoPageRoute(builder: (_) => PopularMoviesPage());
          case TopRatedMoviesPage.routeName:
            return CupertinoPageRoute(builder: (_) => TopRatedMoviesPage());
          case MovieDetailPage.routeName:
            final id = settings.arguments as int;
            return MaterialPageRoute(
              builder: (_) => MovieDetailPage(id: id),
              settings: settings,
            );
          case SearchPage.routeName:
            return CupertinoPageRoute(builder: (_) => SearchPage());
          case WatchlistMoviesPage.routeName:
            return MaterialPageRoute(builder: (_) => WatchlistMoviesPage());
          case AboutPage.routeName:
            return MaterialPageRoute(builder: (_) => AboutPage());
          case HomeTvPage.routeName:
            return MaterialPageRoute(builder: (_) => const HomeTvPage());
          case TvListPage.routeName:
            final category = settings.arguments as TvCategory;
            return CupertinoPageRoute(
              builder: (_) => TvListPage(category: category),
            );
          case TvDetailPage.routeName:
            final id = settings.arguments as int;
            return MaterialPageRoute(
              builder: (_) => TvDetailPage(id: id),
              settings: settings,
            );
          case TvSeasonPage.routeName:
            final args = settings.arguments as ({int tvId, Season season});
            return CupertinoPageRoute(
              builder: (_) =>
                  TvSeasonPage(tvId: args.tvId, season: args.season),
            );
          case SearchTvPage.routeName:
            return CupertinoPageRoute(builder: (_) => const SearchTvPage());
          case WatchlistTvPage.routeName:
            return MaterialPageRoute(builder: (_) => const WatchlistTvPage());
          default:
            return MaterialPageRoute(
              builder: (_) {
                return Scaffold(body: Center(child: Text('Page not found :(')));
              },
            );
        }
      },
    );
  }
}
