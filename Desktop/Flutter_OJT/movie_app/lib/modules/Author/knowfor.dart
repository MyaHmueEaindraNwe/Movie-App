import 'package:flutter/material.dart';
import 'package:movie_app/model/Author/knowfor.dart';
import 'package:movie_app/modules/Details/details.dart';
import 'package:movie_app/service/Author/knowforapi.dart';

class KnowForTab extends StatefulWidget {
  final int authorId;

  const KnowForTab({Key? key, required this.authorId}) : super(key: key);

  @override
  _KnowForTabState createState() => _KnowForTabState();
}

class _KnowForTabState extends State<KnowForTab> {
  late Future<List<KnownFor>> _knownForFuture;

  @override
  void initState() {
    super.initState();
    _knownForFuture = KnowForApi().fetchKnownFor(widget.authorId);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<KnownFor>>(
      future: _knownForFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text("No movies available"));
        }

        final movies = snapshot.data!;

        return ListView.builder(
          padding: EdgeInsets.all(8.0),
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetailsPage(movieId: movie.id),
                  ),
                );
              },
              child: Card(
                margin: EdgeInsets.symmetric(vertical: 8.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10)),
                      child: movie.posterPath.isNotEmpty
                          ? Image.network(
                              "https://image.tmdb.org/t/p/w200${movie.posterPath}",
                              fit: BoxFit.cover,
                              width: 100,
                              height: 150,
                            )
                          : Container(
                              width: 100,
                              height: 150,
                              color: Colors.grey,
                              child: Icon(Icons.movie,
                                  color: Colors.white, size: 50),
                            ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie.title,
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Icon(Icons.star,
                                    color: Colors.yellow, size: 16.0),
                                SizedBox(width: 4.0),
                                Text(movie.rating.toStringAsFixed(1)),
                              ],
                            ),
                            SizedBox(height: 8.0),
                            Row(
                              children: [
                                Icon(Icons.movie,
                                    color: Colors.blue, size: 16.0),
                                SizedBox(width: 4.0),
                                Expanded(
                                  child: Text(movie.genreNames.join(', '),
                                      style: TextStyle(fontSize: 14),
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.0),
                            Row(
                              children: [
                                Icon(Icons.calendar_today,
                                    color: Colors.green, size: 16.0),
                                SizedBox(width: 4.0),
                                Text(movie.releaseDate),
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
      },
    );
  }
}
