import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/movie_list_blocs.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/bloc_mocks.dart';

void main() {
  late MockWatchlistMoviesBloc mockBloc;

  setUp(() {
    mockBloc = MockWatchlistMoviesBloc();
  });

  Widget makeTestableWidget(Widget home) {
    return BlocProvider<WatchlistMoviesBloc>.value(
      value: mockBloc,
      child: MaterialApp(
        home: home,
        navigatorObservers: [routeObserver],
        routes: {'/other': (_) => const Text('other')},
      ),
    );
  }

  testWidgets('should display progress bar when loading', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestLoading());

    await tester.pumpWidget(makeTestableWidget(WatchlistMoviesPage()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display movie cards when data is loaded', (tester) async {
    when(() => mockBloc.state).thenReturn(RequestLoaded(testMovieList));

    await tester.pumpWidget(makeTestableWidget(WatchlistMoviesPage()));

    verify(() => mockBloc.add(const FetchList())).called(1);
    expect(find.byType(MovieCard), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestError('Error message'));

    await tester.pumpWidget(makeTestableWidget(WatchlistMoviesPage()));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });

  testWidgets('should display nothing when state is empty', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestEmpty());

    await tester.pumpWidget(makeTestableWidget(WatchlistMoviesPage()));

    expect(find.byType(ListView), findsNothing);
  });

  testWidgets('should refetch watchlist when coming back to the page', (
    tester,
  ) async {
    when(() => mockBloc.state).thenReturn(const RequestLoaded(<Movie>[]));

    await tester.pumpWidget(makeTestableWidget(WatchlistMoviesPage()));
    final context = tester.element(find.byType(WatchlistMoviesPage));
    Navigator.pushNamed(context, '/other');
    await tester.pumpAndSettle();
    Navigator.pop(tester.element(find.text('other')));
    await tester.pumpAndSettle();

    verify(() => mockBloc.add(const FetchList())).called(2);
  });
}
