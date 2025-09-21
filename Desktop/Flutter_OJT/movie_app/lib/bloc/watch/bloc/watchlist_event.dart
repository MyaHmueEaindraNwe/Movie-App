import 'package:equatable/equatable.dart';

abstract class WatchlistEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadWatchlist extends WatchlistEvent {}

class AddToWatchlist extends WatchlistEvent {
  final Map<String, dynamic> movie;

  AddToWatchlist(this.movie);

  @override
  List<Object> get props => [movie];
}

class RemoveFromWatchlist extends WatchlistEvent {
  final int movieId;

  RemoveFromWatchlist(this.movieId);

  @override
  List<Object> get props => [movieId];
}