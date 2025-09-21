import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/watch/bloc/watchlist_bloc.dart';
import 'package:movie_app/bloc/watch/bloc/watchlist_event.dart';
import 'package:movie_app/bloc/watch/bloc/watchlist_state.dart';
import 'package:movie_app/model/Details/cast.dart';
import 'package:movie_app/model/Details/detail.dart';
import 'package:movie_app/model/Details/reviews.dart';
import 'package:movie_app/modules/Details/aboutmovie.dart';
import 'package:movie_app/modules/Details/reviews.dart';
import 'package:movie_app/modules/Details/cast.dart';
import 'package:movie_app/service/Detail/detailsapi.dart';

class MovieDetailsPage extends StatefulWidget {
  final int movieId;

  MovieDetailsPage({required this.movieId});

  @override
  _MovieDetailsPageState createState() => _MovieDetailsPageState();
}

class _MovieDetailsPageState extends State<MovieDetailsPage>
    with SingleTickerProviderStateMixin {
  late Future<MovieDetails> futureMovieDetails;
  late Future<List<MovieReview>> futureReviews;
  late Future<List<MovieCast>> futureCast;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    futureMovieDetails = DetailsApiService().fetchMovieDetails(widget.movieId);
    futureReviews = DetailsApiService().fetchMovieReviews(widget.movieId);
    futureCast = DetailsApiService().fetchMovieCast(widget.movieId);
    _tabController = TabController(length: 3, vsync: this);
  }

  void _toggleSaveMovie(bool isCurrentlySaved, MovieDetails movie) {
    if (isCurrentlySaved) {
      context.read<WatchlistBloc>().add(RemoveFromWatchlist(movie.id));
    } else {
      final movieData = {
        "id": movie.id,
        "title": movie.title,
        "image": movie.posterUrl,
        "rating": movie.rating,
        "genre": movie.genreNames.join(', '),
        "year": movie.releaseYear
      };
      context.read<WatchlistBloc>().add(AddToWatchlist(movieData));
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Movie Details'),
        actions: [
          BlocBuilder<WatchlistBloc, WatchlistState>(
            builder: (context, state) {
              bool isSaved = false;
              if (state is WatchlistLoaded) {
                isSaved =
                    state.movies.any((movie) => movie["id"] == widget.movieId);
              }

              return IconButton(
                icon: Icon(Icons.savings,
                    color: isSaved ? Colors.blue : Colors.black),
                onPressed: () {
                  futureMovieDetails
                      .then((movie) => _toggleSaveMovie(isSaved, movie));
                },
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<MovieDetails>(
        future: futureMovieDetails,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Failed to load movie details'));
          } else if (snapshot.hasData) {
            final movie = snapshot.data!;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMovieDetails(movie),
                TabBar(
                  controller: _tabController,
                  labelColor: Colors.black,
                  indicatorColor: Colors.blue,
                  tabs: [
                    Tab(text: 'About Movie'),
                    Tab(text: 'Reviews'),
                    Tab(text: 'Cast'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      AboutMoviePage(movieId: widget.movieId),
                      FutureBuilder<List<MovieReview>>(
                        future: futureReviews,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          } else if (snapshot.hasError) {
                            return Center(
                                child: Text('Failed to load reviews'));
                          } else if (snapshot.hasData) {
                            return MovieReviewsPage(reviews: snapshot.data!);
                          } else {
                            return Center(child: Text('No reviews available'));
                          }
                        },
                      ),
                      FutureBuilder<List<MovieCast>>(
                        future: futureCast,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          } else if (snapshot.hasError) {
                            return Center(child: Text('Failed to load cast'));
                          } else if (snapshot.hasData) {
                            return MovieCastPage(cast: snapshot.data!);
                          } else {
                            return Center(
                                child: Text('No cast information available'));
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          } else {
            return Center(child: Text('No movie details found'));
          }
        },
      ),
    );
  }

  Widget _buildMovieDetails(MovieDetails movie) {
    return SizedBox(
      height: 320,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 200,
            child: movie.backdropUrl.isNotEmpty
                ? Image.network(
                    movie.backdropUrl,
                    fit: BoxFit.cover,
                  )
                : Container(color: Colors.grey),
          ),
          Positioned(
            top: 140,
            left: 16,
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 120,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: movie.posterUrl.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.network(
                            movie.posterUrl,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Container(
                          color: Colors.grey,
                          child: Center(
                            child: Text(
                              'No Image',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                ),
                SizedBox(width: 16),
                Container(
                  width: MediaQuery.of(context).size.width - 120,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 70.0),
                        child: Text(
                          movie.title,
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          softWrap: true,
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Row(
                        children: [
                          Icon(Icons.movie, color: Colors.blue, size: 16.0),
                          SizedBox(width: 5),
                          Expanded(
                            child: Wrap(
                              children: [
                                Text(
                                  movie.genreNames.isNotEmpty
                                      ? movie.genreNames.join(', ')
                                      : 'No genres available',
                                  style: TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(Icons.calendar_today,
                              color: Colors.green, size: 16.0),
                          SizedBox(width: 5),
                          Text('${movie.releaseYear}'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 150,
            right: 16,
            child: Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 24.0),
                SizedBox(width: 4.0),
                Text(
                  '${movie.rating}',
                  style: TextStyle(fontSize: 22.0, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}