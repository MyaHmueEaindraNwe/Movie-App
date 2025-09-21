import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/actor/bloc/actor_bloc.dart';
import 'package:movie_app/bloc/actor/bloc/actor_event.dart';
import 'package:movie_app/bloc/category/bloc/category_bloc.dart';
import 'package:movie_app/bloc/category/bloc/category_event.dart';
import 'package:movie_app/bloc/nowplaying/bloc/now_playing_bloc.dart';
import 'package:movie_app/bloc/nowplaying/bloc/now_playing_event.dart';
import 'package:movie_app/bloc/trending/bloc/trending_bloc.dart';
import 'package:movie_app/bloc/trending/bloc/trending_event.dart';
import 'package:movie_app/modules/Homescreen/actor.dart';
import 'package:movie_app/modules/Homescreen/category.dart';
import 'package:movie_app/modules/Homescreen/nowplaying.dart';
import 'package:movie_app/modules/Homescreen/trending.dart';
import 'package:movie_app/modules/WatchList/watchlist.dart';
import 'package:movie_app/modules/search.dart';
import 'package:movie_app/service/Homescreen/actorapi.dart';
import 'package:movie_app/service/Homescreen/categoryapi.dart';
import 'package:movie_app/service/Homescreen/nowplayingapi.dart';
import 'package:movie_app/service/trendingapi.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomePageContent(),
    MovieSearchPage(),
    WatchlistPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: _selectedIndex == 1
            ? Text('Movie Search',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))
            : _selectedIndex == 2
                ? Text('Watch List',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))
                : Text(
                    'What do you want to watch?',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.watch_later),
            label: 'Watchlist',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        onTap: _onItemTapped,
      ),
    );
  }
}

class HomePageContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              MovieBloc(MovieApiService())..add(FetchTrendingMovies()),
        ),
        BlocProvider(
          create: (context) =>
              CategoryBloc(CategoryApiService())..add(FetchCategoryMovies(28)),
        ),
        BlocProvider(
          create: (context) => NowPlayingBloc(NowPlayingApiService())
            ..add(FetchNowPlayingMovies()),
        ),
        BlocProvider(
          create: (context) => ActorBloc(Actorapi())..add(FetchPopularActors()),
        ),
      ],
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),
            SizedBox(
              height: 250,
              child: TrendingMovies(),
            ),
            SizedBox(
              height: 420,
              child: CategoryScreen(),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 250,
              child: NowPlayingScreen(),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 223,
              child: ActorScreen(),
            ),
          ],
        ),
      ),
    );
  }
}
