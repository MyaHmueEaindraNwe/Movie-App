import 'package:flutter/material.dart';
import 'package:movie_app/model/Details/cast.dart';
import 'package:movie_app/modules/Author/author.dart';

class MovieCastPage extends StatelessWidget {
  final List<MovieCast> cast;

  MovieCastPage({required this.cast});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.0,
      ),
      itemCount: cast.length,
      itemBuilder: (context, index) {
        final castMember = cast[index];
        return Padding(
          padding: EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AuthorDetail(authorId: castMember.id),
                ),
              );
            },
            child: Column(
              children: [
                castMember.profileUrl.isNotEmpty
                    ? CircleAvatar(
                        radius: 40.0,
                        backgroundImage: NetworkImage(castMember.profileUrl),
                      )
                    : CircleAvatar(
                        radius: 40.0,
                        backgroundColor: Colors.grey,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                SizedBox(height: 8.0),
                Text(
                  castMember.name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                Text(
                  castMember.character,
                  style: TextStyle(fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
