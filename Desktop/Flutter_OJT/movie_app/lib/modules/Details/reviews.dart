import 'package:flutter/material.dart';
import 'package:movie_app/model/Details/reviews.dart';
import 'package:movie_app/modules/Details/seemore.dart';

class MovieReviewsPage extends StatelessWidget {
  final List<MovieReview> reviews;

  MovieReviewsPage({required this.reviews});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: reviews.length,
      itemBuilder: (context, index) {
        final review = reviews[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            elevation: 2.0,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 
                  Column(
                    children: [
                      review.avatarPath.isNotEmpty
                          ? CircleAvatar(
                              backgroundImage: NetworkImage(
                                  'https://www.themoviedb.org/t/p/w500${review.avatarPath}'),
                              radius: 20,
                            )
                          : CircleAvatar(
                              backgroundColor: Colors.grey,
                              radius: 20,
                              child: Icon(Icons.person, color: Colors.white),
                            ),
                      SizedBox(height: 8.0),
                 
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 20.0),
                          SizedBox(height: 4.0),
                          Text(
                            review.rating.toString(),
                            style: TextStyle(fontSize: 14.0),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(width: 8.0),
                  
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       
                        Text(
                          review.author,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                        ),
                        SizedBox(height: 8.0),
                      
                        ReviewContentWithSeeMore(content: review.content),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
