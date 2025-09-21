import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/watch/bloc/watchlist_event.dart';
import 'package:movie_app/bloc/watch/bloc/watchlist_state.dart';
import 'package:movie_app/modules/WatchList/database/watchlist_db.dart';


class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final WatchlistDatabase watchlistDatabase;

  WatchlistBloc(this.watchlistDatabase) : super(WatchlistInitial()) {
    on<LoadWatchlist>((event, emit) async {
      try {
        final movies = await watchlistDatabase.fetchMovies();
        emit(WatchlistLoaded(movies));
      } catch (e) {
        emit(WatchlistError("Failed to load watchlist"));
      }
    });

    on<AddToWatchlist>((event, emit) async {
      await watchlistDatabase.addMovie(event.movie);
      add(LoadWatchlist()); 
    });

    on<RemoveFromWatchlist>((event, emit) async {
      await watchlistDatabase.removeMovie(event.movieId);
      add(LoadWatchlist()); 
    });
  }
}