import 'package:flutter/material.dart';
import '../../models/restaurant.dart';

import 'chip/restaurant_type_chip.dart';
import 'chip/stars_chip.dart';

class RestaurantItem extends StatelessWidget {
  final Restaurant restaurant;
  final VoidCallback onClick;
  const RestaurantItem({super.key, required this.restaurant, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        padding: EdgeInsets.all(15),
        margin: EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 156, 184, 100),
          borderRadius: BorderRadius.circular(20)
        ),
      
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(restaurant.name),
            const SizedBox(height: 15),
            Row(
              children: [
                StarsChip(average: restaurant.comments.isNotEmpty ? restaurant.comments.fold(0.0, (sum, c) => sum + c.star) / restaurant.comments.length : 0.0),
                const SizedBox(width: 25),
                RestaurantTypeChip(type: restaurant.type)
              ],
            )
          ],
        ),
      ),
    );
  }
}