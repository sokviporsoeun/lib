// Widget to disaply a restaurant stars chip
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double average;
  const StarsChip({super.key, required this.average});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(
        Icons.star,
        size: 18,
      ),
      label: Text(average.toStringAsFixed(1)),
      backgroundColor: Colors.white,
      side: BorderSide(color: Colors.black, width: 1),
    );
  }
}