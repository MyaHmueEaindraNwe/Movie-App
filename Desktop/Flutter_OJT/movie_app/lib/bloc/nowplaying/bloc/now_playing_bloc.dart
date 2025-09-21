import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/nowplaying/bloc/now_playing_event.dart';
import 'package:movie_app/bloc/nowplaying/bloc/now_playing_state.dart';
import 'package:movie_app/service/Homescreen/nowplayingapi.dart';

class NowPlayingBloc extends Bloc<NowPlayingEvent, NowPlayingState> {
  final NowPlayingApiService apiService;

  NowPlayingBloc(this.apiService) : super(NowPlayingInitial()) {
    on<FetchNowPlayingMovies>((event, emit) async {
      emit(NowPlayingLoading()); 
      try {
        final movies = await apiService.fetchNowPlayingMovies();
        emit(NowPlayingLoaded(movies)); 
      } catch (e) {
        emit(NowPlayingError(e.toString())); 
      }
    });
  }
}