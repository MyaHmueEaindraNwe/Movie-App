import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/service/Homescreen/actorapi.dart';
import 'actor_event.dart';
import 'actor_state.dart';

class ActorBloc extends Bloc<ActorEvent, ActorState> {
  final Actorapi detailsApiService;

  ActorBloc(this.detailsApiService) : super(ActorInitial()) {
    on<FetchPopularActors>((event, emit) async {
      emit(ActorLoading());
      try {
        final actors = await detailsApiService.fetchPopularActors();
        emit(ActorLoaded(actors));
      } catch (e) {
        emit(ActorError('Failed to load popular actors'));
      }
    });
  }
}