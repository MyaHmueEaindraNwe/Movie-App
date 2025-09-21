import 'package:equatable/equatable.dart';
import 'package:movie_app/model/Homescreen/category.dart';

abstract class CategoryState extends Equatable {
  const CategoryState();

  @override
  List<Object> get props => [];
}

class CategoryLoading extends CategoryState {}

class CategoryLoaded extends CategoryState {
  final List<MovieCategory> movies;

  CategoryLoaded(this.movies);

  @override
  List<Object> get props => [movies];
}

class CategoryError extends CategoryState {
  final String message;

  CategoryError(this.message);

  @override
  List<Object> get props => [message];
}
