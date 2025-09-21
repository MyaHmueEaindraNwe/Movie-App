import 'package:flutter/material.dart';
import 'package:movie_app/model/Author/overview.dart';
import 'package:movie_app/service/Author/overviewapi.dart';

class OverviewPage extends StatefulWidget {
  final int authorId;

  const OverviewPage({Key? key, required this.authorId}) : super(key: key);

  @override
  _OverviewPageState createState() => _OverviewPageState();
}

class _OverviewPageState extends State<OverviewPage> {
  late Future<Overview> _overviewFuture;

  @override
  void initState() {
    super.initState();
    _overviewFuture = OverviewApi().fetchOverview(widget.authorId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Biography")),
      body: FutureBuilder<Overview>(
        future: _overviewFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final overview = snapshot.data!;
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  overview.biography,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            );
          } else {
            return Center(child: Text('No data available'));
          }
        },
      ),
    );
  }
}
