import 'package:equatable/equatable.dart';

abstract class CategoryEvent extends Equatable {
  const CategoryEvent();

  @override
  List<Object> get props => [];
}

class FetchCategoryMovies extends CategoryEvent {
  final int genreId;

  FetchCategoryMovies(this.genreId);

  @override
  List<Object> get props => [genreId];
}


