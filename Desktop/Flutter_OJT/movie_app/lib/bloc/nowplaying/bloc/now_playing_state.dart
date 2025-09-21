import 'package:equatable/equatable.dart';
import 'package:movie_app/model/Homescreen/nowplaying.dart';

abstract class NowPlayingState extends Equatable {
  @override
  List<Object> get props => [];
}

class NowPlayingInitial extends NowPlayingState {}

class NowPlayingLoading extends NowPlayingState {}

class NowPlayingLoaded extends NowPlayingState {
  final List<NowPlayingMovie> movies;

  NowPlayingLoaded(this.movies);

  @override
  List<Object> get props => [movies];
}

class NowPlayingError extends NowPlayingState {
  final String message;

  NowPlayingError(this.message);

  @override
  List<Object> get props => [message];
}