import 'package:equatable/equatable.dart';

abstract class WatchlistState extends Equatable {
  @override
  List<Object> get props => [];
}

class WatchlistInitial extends WatchlistState {}

class WatchlistLoaded extends WatchlistState {
  final List<Map<String, dynamic>> movies;

  WatchlistLoaded(this.movies);

  @override
  List<Object> get props => [movies];
}

class WatchlistError extends WatchlistState {
  final String message;

  WatchlistError(this.message);

  @override
  List<Object> get props => [message];
}
