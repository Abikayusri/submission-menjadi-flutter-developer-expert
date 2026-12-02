import 'package:ditonton/common/request_state.dart';
import 'package:ditonton/presentation/cubit/movie/movie_list_cubits.dart';
import 'package:ditonton/presentation/pages/top_rated_movies_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/cubit_mocks.dart';

void main() {
  late MockTopRatedMoviesCubit mockBloc;

  setUp(() {
    mockBloc = MockTopRatedMoviesCubit();
  });

  Widget makeTestableWidget(Widget body) {
    return BlocProvider<TopRatedMoviesCubit>.value(
      value: mockBloc,
      child: MaterialApp(home: body),
    );
  }

  testWidgets('Page should fetch data and display progress bar when loading', (
    tester,
  ) async {
    when(() => mockBloc.state).thenReturn(const RequestLoading());

    await tester.pumpWidget(makeTestableWidget(TopRatedMoviesPage()));

    verify(() => mockBloc.fetch()).called(1);
    expect(find.byType(Center), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Page should display ListView when data is loaded', (
    tester,
  ) async {
    when(() => mockBloc.state).thenReturn(RequestLoaded(testMovieList));

    await tester.pumpWidget(makeTestableWidget(TopRatedMoviesPage()));

    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('Page should display text with message when Error', (
    tester,
  ) async {
    when(() => mockBloc.state).thenReturn(const RequestError('Error message'));

    await tester.pumpWidget(makeTestableWidget(TopRatedMoviesPage()));

    expect(find.byKey(Key('error_message')), findsOneWidget);
  });

  testWidgets('Page should display nothing when state is empty', (
    tester,
  ) async {
    when(() => mockBloc.state).thenReturn(const RequestEmpty());

    await tester.pumpWidget(makeTestableWidget(TopRatedMoviesPage()));

    expect(find.byType(ListView), findsNothing);
  });
}
