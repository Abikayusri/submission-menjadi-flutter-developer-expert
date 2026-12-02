import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_list_blocs.dart';
import 'package:ditonton/presentation/pages/watchlist_tv_page.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/bloc_mocks.dart';

void main() {
  late MockWatchlistTvBloc mockBloc;

  setUp(() {
    mockBloc = MockWatchlistTvBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return BlocProvider<WatchlistTvBloc>.value(
      value: mockBloc,
      child: MaterialApp(home: body, navigatorObservers: [routeObserver]),
    );
  }

  testWidgets('should fetch watchlist when page is opened', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestLoading());

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));

    verify(() => mockBloc.add(const FetchList())).called(1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should refetch watchlist when coming back to page', (
    tester,
  ) async {
    when(() => mockBloc.state).thenReturn(const RequestLoaded(<Tv>[]));

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(MaterialPageRoute(builder: (_) => const SizedBox()));
    await tester.pumpAndSettle();
    navigator.pop();
    await tester.pumpAndSettle();

    verify(() => mockBloc.add(const FetchList())).called(2);
  });

  testWidgets('should display list when data is loaded', (tester) async {
    when(() => mockBloc.state)
        .thenReturn(const RequestLoaded([testWatchlistTv]));

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));

    expect(find.byType(TvCard), findsOneWidget);
  });

  testWidgets('should display empty text when watchlist is empty', (
    tester,
  ) async {
    when(() => mockBloc.state).thenReturn(const RequestLoaded(<Tv>[]));

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));

    expect(find.text('No TV series in your watchlist yet'), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestError('Error message'));

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });

  testWidgets('should display nothing when state is empty', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestEmpty());

    await tester.pumpWidget(makeTestableWidget(const WatchlistTvPage()));

    expect(find.byType(ListView), findsNothing);
  });
}
