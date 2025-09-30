import 'package:equatable/equatable.dart';

class FoodItem extends Equatable {
  final int id;
  final String name;
  final String description;
  final double price;

  FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
  });

  @override
  List<Object?> get props => [id, name, description, price];
}
