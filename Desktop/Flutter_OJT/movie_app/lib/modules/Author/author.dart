import 'package:flutter/material.dart';
import 'package:movie_app/model/Author/author.dart';
import 'package:movie_app/model/Author/overview.dart';
import 'package:movie_app/modules/Author/knowfor.dart';
import 'package:movie_app/service/Author/authorapi.dart';
import 'package:movie_app/service/Author/overviewapi.dart';

class AuthorDetail extends StatefulWidget {
  final int authorId;

  const AuthorDetail({Key? key, required this.authorId}) : super(key: key);

  @override
  _AuthorDetailState createState() => _AuthorDetailState();
}

class _AuthorDetailState extends State<AuthorDetail> {
  late Future<Author> _authorFuture;
  late Future<Overview> _overviewFuture;

  @override
  void initState() {
    super.initState();
    _authorFuture = AuthorApi().fetchAuthorDetails(widget.authorId);
    _overviewFuture = OverviewApi().fetchOverview(widget.authorId);
  }

  String formatBirthdate(String? birthDate) {
    if (birthDate == null || birthDate.isEmpty)
      return "Birthdate not available";

    try {
      DateTime birthDateObj = DateTime.parse(birthDate);
      DateTime today = DateTime.now();

      // Format the birthdate (e.g., June 28, 1966)
      String formattedDate =
          "${_monthNames[birthDateObj.month - 1]} ${birthDateObj.day}, ${birthDateObj.year}";

      int age = today.year - birthDateObj.year;
      if (today.month < birthDateObj.month ||
          (today.month == birthDateObj.month && today.day < birthDateObj.day)) {
        age--;
      }

      return "$formattedDate (${age} years old)";
    } catch (e) {
      return "Invalid birthdate format";
    }
  }

  final List<String> _monthNames = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail')),
      body: FutureBuilder<Author>(
        future: _authorFuture,
        builder: (context, authorSnapshot) {
          if (authorSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (authorSnapshot.hasError) {
            return Center(child: Text('Error: ${authorSnapshot.error}'));
          } else if (!authorSnapshot.hasData) {
            return Center(child: Text('No data available'));
          }

          final author = authorSnapshot.data!;

          return DefaultTabController(
            length: 2,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 50.0,
                        backgroundImage: author.profilePath.isNotEmpty
                            ? NetworkImage(
                                'https://image.tmdb.org/t/p/w500${author.profilePath}')
                            : AssetImage('assets/no_image.png')
                                as ImageProvider,
                        backgroundColor: Colors.grey,
                        child: author.profilePath.isEmpty
                            ? Icon(Icons.person,
                                color: Colors.white, size: 50.0)
                            : null,
                      ),
                      SizedBox(width: 16.0),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(author.name,
                                style: TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold)),
                            SizedBox(height: 8.0),
                            Text(
                              author.gender == 1
                                  ? 'Female'
                                  : author.gender == 2
                                      ? 'Male'
                                      : 'Unknown',
                              style: TextStyle(fontSize: 18),
                            ),
                            SizedBox(height: 8.0),
                            Text(
                              formatBirthdate(author.birthDate),
                              style: TextStyle(fontSize: 15),
                            ),
                            SizedBox(height: 8.0),
                            Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.blue,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12.0, vertical: 4.0),
                                  child: Text(
                                    author.knownForDepartment,
                                    style: TextStyle(
                                        fontSize: 15, color: Colors.white),
                                  ),
                                ),
                                Spacer(),
                                Row(
                                  children: [
                                    Icon(Icons.star,
                                        color: Colors.yellow, size: 30.0),
                                    SizedBox(width: 4.0),
                                    Text(author.popularity.toString(),
                                        style: TextStyle(fontSize: 18)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                TabBar(
                  tabs: [
                    Tab(text: 'Overview'),
                    Tab(text: 'Known For'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      FutureBuilder<Overview>(
                        future: _overviewFuture,
                        builder: (context, overviewSnapshot) {
                          if (overviewSnapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          } else if (overviewSnapshot.hasError) {
                            return Center(
                                child:
                                    Text('Error: ${overviewSnapshot.error}'));
                          } else if (!overviewSnapshot.hasData) {
                            return Center(
                                child: Text('No biography available'));
                          }

                          final overview = overviewSnapshot.data!;
                          return SingleChildScrollView(
                            padding: EdgeInsets.all(16.0),
                            child: Text(overview.biography,
                                style: TextStyle(fontSize: 16)),
                          );
                        },
                      ),
                      KnowForTab(authorId: widget.authorId),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
