import 'package:bloc/bloc.dart';
import 'package:movie_app/bloc/trending/bloc/trending_event.dart';
import 'package:movie_app/bloc/trending/bloc/trending_state.dart';

import 'package:movie_app/service/trendingapi.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final MovieApiService apiService;

  MovieBloc(this.apiService) : super(MovieLoading()) {
    on<FetchTrendingMovies>((event, emit) async {
      try {
        final movies = await apiService.fetchTrendingMovies();
        emit(MovieLoaded(movies));
      } catch (e) {
        emit(MovieError('Failed to load trending movies'));
      }
    });
  }
}
