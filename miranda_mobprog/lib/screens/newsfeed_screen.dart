
import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Karl Miranda',
          postContent: 'Welcome to the Philippines',
          numOfLikes: 177,
          date: 'October 11',
          hasImage: true,
          imageUrl: 'https://picsum.photos/id/1015/600/400',
        ),

        NewsFeedCard(
          userName: 'Sherwin Gundang',
          postContent: 'Kicking off the holiday season with ICpEP-NCR!',
          numOfLikes: 200,
          date: 'December 2',
          hasImage: false,
        ),
      ],
    );
  }
}
