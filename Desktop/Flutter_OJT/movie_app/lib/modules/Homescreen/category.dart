
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:movie_app/bloc/category/bloc/category_bloc.dart';
import 'package:movie_app/bloc/category/bloc/category_event.dart';
import 'package:movie_app/bloc/category/bloc/category_state.dart';
import 'package:movie_app/model/genre.dart';
import 'package:movie_app/modules/Details/details.dart';
import 'package:movie_app/service/genreapi.dart';
import 'package:shimmer/shimmer.dart';

class CategoryScreen extends StatefulWidget {
  @override
  _CategoryScreenState createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  late Future<List<Genre>> futureGenres;
  int selectedGenreIndex = 0;

  @override
  void initState() {
    super.initState();
    futureGenres = GenreApiService().fetchGenres();
    futureGenres.then((genres) {
      if (genres.isNotEmpty) {
        BlocProvider.of<CategoryBloc>(context)
            .add(FetchCategoryMovies(genres[selectedGenreIndex].id));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Genre>>(
      future: futureGenres,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        } else if (snapshot.hasError) {
          return const Scaffold(
              body: Center(child: Text('Failed to load genres')));
        } else if (snapshot.hasData) {
          final genres = snapshot.data!;
          return Scaffold(
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 8),
                    height: 50,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: genres.length,
                      itemBuilder: (context, index) {
                        bool isSelected = selectedGenreIndex == index;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedGenreIndex = index;
                            });
                            BlocProvider.of<CategoryBloc>(context)
                                .add(FetchCategoryMovies(genres[index].id));
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            child: Column(
                              children: [
                                Text(
                                  genres[index].name,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color:
                                        isSelected ? Colors.black : Colors.grey,
                                  ),
                                ),
                                if (isSelected)
                                  Container(
                                    margin: const EdgeInsets.only(top: 2),
                                    height: 2,
                                    width: 20,
                                    color: Colors.blue,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: BlocBuilder<CategoryBloc, CategoryState>(
                      builder: (context, state) {
                        if (state is CategoryLoading) {
                          return Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: 5,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    width: 110,
                                    height: 170,
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
                          );
                        } else if (state is CategoryLoaded) {
                          return SizedBox(
                            height: 400,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: (state.movies.length / 6).ceil(),
                              itemBuilder: (context, pageIndex) {
                                int startIndex = pageIndex * 6;
                                int endIndex = (startIndex + 6)
                                    .clamp(0, state.movies.length);
                                List moviesSubset =
                                    state.movies.sublist(startIndex, endIndex);
                                return Padding(
                                  padding: const EdgeInsets.only(right: 13.0),
                                  child: Column(
                                    children: List.generate(2, (rowIndex) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: List.generate(3, (colIndex) {
                                          int movieIndex =
                                              rowIndex * 3 + colIndex;
                                          if (movieIndex <
                                              moviesSubset.length) {
                                            final movie =
                                                moviesSubset[movieIndex];
                                            return Padding(
                                              padding:
                                                  const EdgeInsets.all(5.0),
                                              child: GestureDetector(
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          MovieDetailsPage(
                                                              movieId:
                                                                  movie.id),
                                                    ),
                                                  );
                                                },
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: Image.network(
                                                    'https://image.tmdb.org/t/p/w500${movie.posterPath}',
                                                    width: 110,
                                                    height: 170,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            );
                                          } else {
                                            return const SizedBox(
                                                width: 110, height: 170);
                                          }
                                        }),
                                      );
                                    }),
                                  ),
                                );
                              },
                            ),
                          );
                        } else {
                          return const Center(child: Text('No Data Available'));
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        } else {
          return const Scaffold(body: Center(child: Text('No Data Available')));
        }
      },
    );
  }
}
