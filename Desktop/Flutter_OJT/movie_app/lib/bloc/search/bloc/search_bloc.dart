import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/service/searchapi.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchApiService apiService;

  SearchBloc({required this.apiService}) : super(SearchInitial()) {
    on<FetchSearchResults>((event, emit) async {
      emit(SearchLoading());
      try {
        final movies = await apiService.fetchMovies(event.query);
        if (movies.isEmpty) {
          emit(SearchError("No movies found"));
        } else {
          emit(SearchLoaded(movies));
        }
      } catch (e) {
        emit(SearchError("Error fetching movies: ${e.toString()}"));
      }
    });
  }
}