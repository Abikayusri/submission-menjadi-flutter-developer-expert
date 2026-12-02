import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/presentation/cubit/tv/tv_season_cubit.dart';
import 'package:ditonton/presentation/pages/tv_season_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/cubit_mocks.dart';

void main() {
  late MockTvSeasonCubit mockBloc;

  const page = TvSeasonPage(tvId: 1399, season: testSeason);

  setUp(() {
    mockBloc = MockTvSeasonCubit();
  });

  Widget makeTestableWidget(Widget body) {
    return BlocProvider<TvSeasonCubit>.value(
      value: mockBloc,
      child: MaterialApp(home: body),
    );
  }

  testWidgets('should fetch episodes of the season when page is opened', (
    tester,
  ) async {
    when(() => mockBloc.state).thenReturn(const RequestLoading());

    await tester.pumpWidget(makeTestableWidget(page));

    verify(() => mockBloc.fetch(1399, testSeason.seasonNumber)).called(1);
    expect(find.text(testSeason.name), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display episodes when data is loaded', (tester) async {
    when(() => mockBloc.state).thenReturn(RequestLoaded(testEpisodeList));

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.text('1. Winter Is Coming'), findsOneWidget);
    expect(find.text(testEpisode.airDate!), findsOneWidget);
  });

  testWidgets('should display error message when error', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestError('Error message'));

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byKey(const Key('error_message')), findsOneWidget);
  });

  testWidgets('should display nothing when state is empty', (tester) async {
    when(() => mockBloc.state).thenReturn(const RequestEmpty());

    await tester.pumpWidget(makeTestableWidget(page));

    expect(find.byType(ListView), findsNothing);
  });
}
