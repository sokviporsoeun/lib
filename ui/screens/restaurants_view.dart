import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/restaurant.dart';
import 'restaurant_comments_view.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;
  List<Restaurant> restaurants = [];

  List<Restaurant> get list => isChecked ? restaurants.where((r) => r.type.name == "khmer").toList() : restaurants;
  @override
  void initState(){
    restaurants = widget.restaurants;
    super.initState();
  }
  void onTapRestaurant(Restaurant r) async{
    final ischanged = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RestaurantCommentsView(restaurant: r),
      ),
    );
    if(ischanged == null){
      setState(() {
        
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
              Text("Show Only Khmer Restaurant"),
              ]
            ),
            const SizedBox(height: 25),
            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) => RestaurantItem(restaurant: list[index], onClick: () => onTapRestaurant(list[index]),)
              ),
            )
          ]
        ),
      ),      // YOUR CODE
    );
  }
}
 