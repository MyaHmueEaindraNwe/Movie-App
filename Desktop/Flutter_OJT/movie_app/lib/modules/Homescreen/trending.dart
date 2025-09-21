import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/trending/bloc/trending_bloc.dart';
import 'package:movie_app/bloc/trending/bloc/trending_event.dart';
import 'package:movie_app/bloc/trending/bloc/trending_state.dart';
import 'package:movie_app/modules/Details/details.dart';
import 'package:movie_app/service/trendingapi.dart';

// ignore: use_key_in_widget_constructors
class TrendingMovies extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MovieBloc(MovieApiService())..add(FetchTrendingMovies()),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trending Movies',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                BlocBuilder<MovieBloc, MovieState>(
                  builder: (context, state) {
                    if (state is MovieLoading) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(5, (index) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Container(
                                width: 120,
                                height: 170,
                                color: Colors.grey[300], 
                              ),
                            );
                          }),
                        ),
                      );
                    } else if (state is MovieLoaded) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: state.movies.map((movie) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          MovieDetailsPage(movieId: movie.id),
                                    ),
                                  );
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    'https://image.tmdb.org/t/p/w500${movie.posterPath}',
                                    width: 120,
                                    height: 170,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    } else {
                      return Center(child: Text('No Data Available'));
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
