// YOUR CODE
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_comment.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';
import '../widgets/comment_feedback.dart';
import 'restaurant_comments_form.dart';

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;
  const RestaurantCommentsView({super.key, required this.restaurant});

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  List<RestaurantComment> comments = [];
  double get average => comments.isNotEmpty ? comments.fold(0.0, (sum, c) => sum + c.star) / comments.length : 0.0;
  
  @override
  void initState(){
    comments = widget.restaurant.comments;
    super.initState();
  }
  void onAddComment() async {
    RestaurantComment? comment = await Navigator.push<RestaurantComment>(
      context,
      MaterialPageRoute(
        builder: (context) => RestaurantCommentsForm(),
      ),
    );
    if(comment != null){
      setState(() {
        comments.add(comment);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(onPressed: onAddComment, child: Icon(Icons.add)),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            color: Colors.blue,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(widget.restaurant.name),
                const SizedBox(height: 15),
                Text(widget.restaurant.address),
                const SizedBox(height: 15),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StarsChip(average: average,),
                    const SizedBox(width: 20),
                    RestaurantTypeChip(type: widget.restaurant.type)
                  ],
                )
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: ListView.builder(
                itemCount: comments.length,
                itemBuilder:(context, index) => Comment(comment:  comments[index]),
              )
            ),
          )
        ],
      ),
    );
  }
}