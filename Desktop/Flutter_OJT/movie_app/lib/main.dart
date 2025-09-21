import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/search/bloc/search_bloc.dart';
import 'package:movie_app/bloc/watch/bloc/watchlist_bloc.dart';
import 'package:movie_app/bloc/watch/bloc/watchlist_event.dart';

import 'package:movie_app/modules/Homescreen/homescreen.dart';
import 'package:movie_app/modules/WatchList/database/watchlist_db.dart';
import 'package:movie_app/modules/WatchList/watchlist.dart';
import 'package:movie_app/modules/search.dart';
import 'package:movie_app/modules/splashscreen.dart';
import 'package:movie_app/service/searchapi.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        
        BlocProvider(
          create: (context) => SearchBloc(apiService: SearchApiService()),
        ),
        
        
        BlocProvider(
          create: (context) => WatchlistBloc(WatchlistDatabase.instance)..add(LoadWatchlist()), 
        ),
      ],
      child: MaterialApp(
        title: 'Movie App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/',  
        routes: {
          '/': (context) => SplashScreen(), 
          '/home': (context) => Homescreen(), 
          '/search': (context) => MovieSearchPage(), 
          "/watchlist": (context) => WatchlistPage(),
        },
      ),
    );
  }
}