import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/list_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/tv_list_blocs.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/bloc_mocks.dart';

void main() {
  late MockOnTheAirTvBloc onTheAirBloc;
  late MockPopularTvBloc popularBloc;
  late MockTopRatedTvBloc topRatedBloc;

  setUp(() {
    onTheAirBloc = MockOnTheAirTvBloc();
    popularBloc = MockPopularTvBloc();
    topRatedBloc = MockTopRatedTvBloc();
  });

  void arrangeState(RequestState<List<Tv>> state) {
    when(() => onTheAirBloc.state).thenReturn(state);
    when(() => popularBloc.state).thenReturn(state);
    when(() => topRatedBloc.state).thenReturn(state);
  }

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OnTheAirTvBloc>.value(value: onTheAirBloc),
        BlocProvider<PopularTvBloc>.value(value: popularBloc),
        BlocProvider<TopRatedTvBloc>.value(value: topRatedBloc),
      ],
      child: MaterialApp(
        home: body,
        onGenerateRoute: (settings) => MaterialPageRoute(
          builder: (_) => Text('route ${settings.name} ${settings.arguments}'),
        ),
      ),
    );
  }

  testWidgets('should fetch all tv categories when page is opened', (
    tester,
  ) async {
    arrangeState(const RequestEmpty());

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));

    verify(() => onTheAirBloc.add(const FetchList())).called(1);
    verify(() => popularBloc.add(const FetchList())).called(1);
    verify(() => topRatedBloc.add(const FetchList())).called(1);
  });

  testWidgets('should display progress bars when loading', (tester) async {
    arrangeState(const RequestLoading());

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));

    expect(find.byType(CircularProgressIndicator), findsNWidgets(3));
  });

  testWidgets('should display three poster lists when data is loaded', (
    tester,
  ) async {
    arrangeState(RequestLoaded(testTvList));

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));

    expect(find.text('On The Air'), findsOneWidget);
    expect(find.text('Popular'), findsOneWidget);
    expect(find.text('Top Rated'), findsOneWidget);
    expect(find.byType(ListView), findsNWidgets(3));
  });

  testWidgets('should display failed text when error', (tester) async {
    arrangeState(const RequestError('Failed'));

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));

    expect(find.text('Failed'), findsNWidgets(3));
  });

  testWidgets('should open tv list page when see more is tapped', (
    tester,
  ) async {
    arrangeState(const RequestError('Failed'));

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));
    await tester.tap(find.text('See More').at(1));
    await tester.pumpAndSettle();

    expect(
      find.text('route ${TvListPage.routeName} ${TvCategory.popular}'),
      findsOneWidget,
    );
  });

  testWidgets('should open search page when search icon is tapped', (
    tester,
  ) async {
    arrangeState(const RequestError('Failed'));

    await tester.pumpWidget(makeTestableWidget(const HomeTvPage()));
    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();

    expect(find.textContaining('/search-tv'), findsOneWidget);
  });
}
