import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/presentation/cubit/tv/tv_list_cubits.dart';
import 'package:ditonton/presentation/pages/tv_list_page.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_tv_objects.dart';
import '../../../helpers/cubit_mocks.dart';

void main() {
  late MockOnTheAirTvCubit onTheAirBloc;
  late MockPopularTvCubit popularBloc;
  late MockTopRatedTvCubit topRatedBloc;

  setUp(() {
    onTheAirBloc = MockOnTheAirTvCubit();
    popularBloc = MockPopularTvCubit();
    topRatedBloc = MockTopRatedTvCubit();
  });

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OnTheAirTvCubit>.value(value: onTheAirBloc),
        BlocProvider<PopularTvCubit>.value(value: popularBloc),
        BlocProvider<TopRatedTvCubit>.value(value: topRatedBloc),
      ],
      child: MaterialApp(home: body),
    );
  }

  group('on the air', () {
    const page = TvListPage(category: TvCategory.onTheAir);

    testWidgets('should fetch data and show title', (tester) async {
      when(() => onTheAirBloc.state).thenReturn(const RequestLoading());

      await tester.pumpWidget(makeTestableWidget(page));

      verify(() => onTheAirBloc.fetch()).called(1);
      expect(find.text('On The Air TV Series'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display list when data is loaded', (tester) async {
      when(() => onTheAirBloc.state).thenReturn(RequestLoaded(testTvList));

      await tester.pumpWidget(makeTestableWidget(page));

      expect(find.byType(TvCard), findsOneWidget);
    });
  });

  group('popular', () {
    const page = TvListPage(category: TvCategory.popular);

    testWidgets('should fetch data when page is opened', (tester) async {
      when(() => popularBloc.state).thenReturn(const RequestEmpty());

      await tester.pumpWidget(makeTestableWidget(page));

      verify(() => popularBloc.fetch()).called(1);
      expect(find.byType(ListView), findsNothing);
    });

    testWidgets('should display list when data is loaded', (tester) async {
      when(() => popularBloc.state).thenReturn(RequestLoaded(testTvList));

      await tester.pumpWidget(makeTestableWidget(page));

      expect(find.byType(ListView), findsOneWidget);
      expect(find.text(testTv.name), findsOneWidget);
    });

    testWidgets('should display error message when error', (tester) async {
      when(() => popularBloc.state)
          .thenReturn(const RequestError('Error message'));

      await tester.pumpWidget(makeTestableWidget(page));

      expect(find.byKey(const Key('error_message')), findsOneWidget);
      expect(find.text('Error message'), findsOneWidget);
    });
  });

  group('top rated', () {
    const page = TvListPage(category: TvCategory.topRated);

    testWidgets('should fetch data and display list', (tester) async {
      when(() => topRatedBloc.state).thenReturn(RequestLoaded(testTvList));

      await tester.pumpWidget(makeTestableWidget(page));

      verify(() => topRatedBloc.fetch()).called(1);
      expect(find.byType(TvCard), findsOneWidget);
    });
  });
}
