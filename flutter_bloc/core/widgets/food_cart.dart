import 'package:flutter/material.dart';
import '../data/models/food_item_model.dart';

class FoodCard extends StatelessWidget {
  final FoodItemModel item;

  const FoodCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        title: Text(item.name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(item.description),
        trailing: Text("\$${item.price.toStringAsFixed(2)}"),
      ),
    );
  }
}
