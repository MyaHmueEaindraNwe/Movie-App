import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/bloc/actor/bloc/actor_bloc.dart';
import 'package:movie_app/bloc/actor/bloc/actor_state.dart';
import 'package:movie_app/modules/Author/author.dart';
import 'package:shimmer/shimmer.dart';  

class ActorScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActorBloc, ActorState>(
      builder: (context, state) {
        if (state is ActorLoading) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Popular Actor',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 160, 
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        } else if (state is ActorLoaded) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Popular Actor',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 160, 
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.actors.length,
                    itemBuilder: (context, index) {
                      final actor = state.actors[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AuthorDetail(authorId: actor.id),
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      actor.profilePath.isNotEmpty
                                          ? 'https://image.tmdb.org/t/p/w185${actor.profilePath}'
                                          : 'https://via.placeholder.com/185',
                                    ),
                                    fit: BoxFit.cover, 
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              SizedBox(
                                width: 100, 
                                child: Text(
                                  actor.name,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                  maxLines: 2, 
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        } else if (state is ActorError) {
          return Center(child: Text(state.message));
        } else {
          return Center(child: Text("No actor data available"));
        }
      },
    );
  }
}