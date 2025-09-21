import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/search/bloc/search_bloc.dart';
import 'package:movie_app/bloc/search/bloc/search_event.dart';
import 'package:movie_app/bloc/search/bloc/search_state.dart';
import 'package:movie_app/modules/Details/details.dart';
import 'package:shimmer/shimmer.dart';

class MovieSearchPage extends StatefulWidget {
  @override
  _MovieSearchPageState createState() => _MovieSearchPageState();
}

class _MovieSearchPageState extends State<MovieSearchPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Enter movie name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    context
                        .read<SearchBloc>()
                        .add(FetchSearchResults(_controller.text));
                  },
                ),
              ),
            ),
            SizedBox(height: 16.0),
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return _buildShimmerLoading();
                  } else if (state is SearchLoaded) {
                    if (state.movies.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/images/nr.png',
                                width: 150.0, height: 150.0),
                            SizedBox(height: 5.0),
                            Text(
                              'We Are Sorry, We Can \nNot Find The Movie :(',
                              style: TextStyle(
                                  fontSize: 18.0, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 8.0),
                            Text(
                              'Find your movie by typing \nthe title, categories, years, etc.',
                              style: TextStyle(fontSize: 16.0),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: state.movies.length,
                      itemBuilder: (context, index) {
                        final movie = state.movies[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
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
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 100.0,
                                  height: 130.0,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    image: DecorationImage(
                                      image: movie.posterPath.isNotEmpty
                                          ? NetworkImage(
                                              'https://image.tmdb.org/t/p/w500/${movie.posterPath}')
                                          : AssetImage(
                                                  'assets/images/placeholder.png')
                                              as ImageProvider, 
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: movie.posterPath.isEmpty
                                      ? Center(
                                          child: Text(
                                            'No Poster',
                                            style: TextStyle(
                                              fontSize: 14.0,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                          ),
                                        )
                                      : null, 
                                ),
                                SizedBox(width: 16.0),
                                Expanded(
                                  child: SizedBox(
                                    height: 156.0,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          movie.title,
                                          style: TextStyle(
                                              fontSize: 18.0,
                                              fontWeight: FontWeight.bold),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 2,
                                        ),
                                        SizedBox(height: 8.0),
                                        Row(
                                          children: [
                                            Icon(Icons.star,
                                                color: Colors.yellow,
                                                size: 16.0),
                                            SizedBox(width: 8.0),
                                            Text('${movie.rating}'),
                                          ],
                                        ),
                                        SizedBox(height: 8.0),
                                        Row(
                                          children: [
                                            Icon(Icons.movie,
                                                color: Colors.blue, size: 16.0),
                                            SizedBox(width: 8.0),
                                            Expanded(
                                              child: Wrap(
                                                children: [
                                                  Text(
                                                      movie.genreNames
                                                          .join(', '),
                                                      style: TextStyle(
                                                          fontSize: 14)),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 8.0),
                                        Row(
                                          children: [
                                            Icon(Icons.calendar_today,
                                                color: Colors.green,
                                                size: 16.0),
                                            SizedBox(width: 8.0),
                                            Text(movie.releaseYear),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is SearchError) {
                    return Center(child: Text(state.message));
                  } else {
                    return Container();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return ListView.builder(
      itemCount: 10, 
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: 100.0,
                  height: 130.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 16.0),
              Expanded(
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 20.0,
                        color: Colors.white,
                      ),
                      SizedBox(height: 8.0),
                      Container(
                        height: 20.0,
                        color: Colors.white,
                      ),
                      SizedBox(height: 8.0),
                      Container(
                        height: 20.0,
                        color: Colors.white,
                      ),
                      SizedBox(height: 8.0),
                      Container(
                        height: 20.0,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
