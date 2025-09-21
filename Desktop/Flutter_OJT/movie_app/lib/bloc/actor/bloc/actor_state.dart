// import 'package:movie_app/model/Homescreen/actor.dart';

// abstract class ActorState {}

// class ActorInitial extends ActorState {}

// class ActorLoading extends ActorState {}

// class ActorLoaded extends ActorState {
//   final List<Actor> actors;

//   ActorLoaded(this.actors);
// }

// class ActorError extends ActorState {
//   final String message;

//   ActorError(this.message);
// }


import 'package:equatable/equatable.dart';
import 'package:movie_app/model/Homescreen/actor.dart';

abstract class ActorState extends Equatable {
  const ActorState();

  @override
  List<Object?> get props => [];
}

class ActorInitial extends ActorState {}

class ActorLoading extends ActorState {}

class ActorLoaded extends ActorState {
  final List<Actor> actors;

  const ActorLoaded(this.actors);

  @override
  List<Object?> get props => [actors];
}

class ActorError extends ActorState {
  final String message;

  const ActorError(this.message);

  @override
  List<Object?> get props => [message];
}