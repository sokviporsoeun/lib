import 'package:flutter/material.dart';
import '../../models/restaurant_comment.dart';

class CommentFeedBack extends StatelessWidget {
  final RestaurantComment comment;
  
  const CommentFeedBack({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {

    return ListTile(
      leading: Text(comment.feedback),
      trailing: Text(comment.star.toString()),
    );
  }
}