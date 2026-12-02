import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:ditonton/presentation/provider/watchlist_movie_notifier.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../dummy_data/dummy_objects.dart';
import 'watchlist_movies_page_test.mocks.dart';

@GenerateMocks([WatchlistMovieNotifier])
void main() {
  late MockWatchlistMovieNotifier mockNotifier;

  setUp(() {
    mockNotifier = MockWatchlistMovieNotifier();
  });

  Widget makeTestableWidget(Widget home) {
    return ChangeNotifierProvider<WatchlistMovieNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(
        home: home,
        navigatorObservers: [routeObserver],
        routes: {'/other': (_) => const Text('other')},
      ),
    );
  }

  testWidgets('should display progress bar when loading', (tester) async {
    when(mockNotifier.watchlistState).thenReturn(RequestState.loading);

    await tester.pumpWidget(makeTestableWidget(WatchlistMoviesPage()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display movie cards when data is loaded', (tester) async {
    when(mockNotifier.watchlistState).thenReturn(RequestState.loaded);
    when(mockNotifier.watchlistMovies).thenReturn(testMovieList);

    await tester.pumpWidget(makeTestableWidget(WatchlistMoviesPage()));
    await tester.pump();

    verify(mockNotifier.fetchWatchlistMovies());
    expect(find.byType(MovieCard), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(mockNotifier.watchlistState).thenReturn(RequestState.error);
    when(mockNotifier.message).thenReturn('Error message');

    await tester.pumpWidget(makeTestableWidget(WatchlistMoviesPage()));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });

  testWidgets('should refetch watchlist when coming back to the page', (
    tester,
  ) async {
    when(mockNotifier.watchlistState).thenReturn(RequestState.loaded);
    when(mockNotifier.watchlistMovies).thenReturn(<Movie>[]);

    await tester.pumpWidget(makeTestableWidget(WatchlistMoviesPage()));
    await tester.pump();
    final context = tester.element(find.byType(WatchlistMoviesPage));
    Navigator.pushNamed(context, '/other');
    await tester.pumpAndSettle();
    Navigator.pop(tester.element(find.text('other')));
    await tester.pumpAndSettle();

    verify(mockNotifier.fetchWatchlistMovies()).called(2);
  });
}
