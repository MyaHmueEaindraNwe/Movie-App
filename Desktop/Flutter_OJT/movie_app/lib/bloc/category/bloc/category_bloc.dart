import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/category/bloc/category_event.dart';
import 'package:movie_app/bloc/category/bloc/category_state.dart';
import 'package:movie_app/service/Homescreen/categoryapi.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryApiService apiService;

  CategoryBloc(this.apiService) : super(CategoryLoading()) {
    on<FetchCategoryMovies>((event, emit) async {
      try {
        final movies = await apiService.fetchMoviesByCategory(event.genreId);
        emit(CategoryLoaded(movies));
      } catch (e) {
        emit(CategoryError('Failed to load category movies: ${e.toString()}'));
      }
    });
  }
}
