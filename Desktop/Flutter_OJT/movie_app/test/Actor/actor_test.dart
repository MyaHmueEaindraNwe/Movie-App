import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:movie_app/bloc/actor/bloc/actor_bloc.dart';
import 'package:movie_app/bloc/actor/bloc/actor_event.dart';
import 'package:movie_app/bloc/actor/bloc/actor_state.dart';
import 'package:movie_app/model/Homescreen/actor.dart';
import 'package:movie_app/service/Homescreen/actorapi.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'actor_test.mocks.dart';

@GenerateMocks([Actorapi])
void main() {
  late ActorBloc actorBloc;
  late MockActorapi mockActorApi;

  setUp(() {
    mockActorApi = MockActorapi();
    actorBloc = ActorBloc(mockActorApi);
  });

  tearDown(() {
    actorBloc.close();
  });

  test('initial state should be ActorInitial', () {
    expect(actorBloc.state, equals(ActorInitial()));
  });

  blocTest<ActorBloc, ActorState>(
    'emits [ActorLoading, ActorLoaded] when FetchPopularActors is added and data is fetched successfully',
    build: () {
      // Arrange: stub fetchPopularActors to return a list of Actor objects
      when(mockActorApi.fetchPopularActors()).thenAnswer((_) async => [
            Actor(
              id: 1,
              name: 'Actor 1',
              profilePath: 'path1',
              knownFor: 'Acting',
              biography: 'No biography available.',
            ),
            Actor(
              id: 2,
              name: 'Actor 2',
              profilePath: 'path2',
              knownFor: 'Directing',
              biography: 'No biography available.',
            ),
          ]);
      return actorBloc;
    },
    act: (bloc) => bloc.add(FetchPopularActors()),
    expect: () => [
      ActorLoading(),
      ActorLoaded([
        Actor(
          id: 1,
          name: 'Actor 1',
          profilePath: 'path1',
          knownFor: 'Acting',
          biography: 'No biography available.',
        ),
        Actor(
          id: 2,
          name: 'Actor 2',
          profilePath: 'path2',
          knownFor: 'Directing',
          biography: 'No biography available.',
        ),
      ])
    ],
  );

  blocTest<ActorBloc, ActorState>(
    'emits [ActorLoading, ActorError] when FetchPopularActors is added and an error occurs',
    build: () {
      // Arrange: stub fetchPopularActors to throw an exception with the expected message
      when(mockActorApi.fetchPopularActors())
          .thenThrow(Exception('Failed to load popular actors'));
      return actorBloc;
    },
    act: (bloc) => bloc.add(FetchPopularActors()),
    expect: () => [
      ActorLoading(),
      ActorError('Failed to load popular actors'),
    ],
  );
}
