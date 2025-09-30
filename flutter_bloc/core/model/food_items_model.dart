import '../../domain/entities/food_item.dart';

class FoodItemModel extends FoodItem {
  FoodItemModel({
    required int id,
    required String name,
    required String description,
    required double price,
  }) : super(id: id, name: name, description: description, price: price);

  static List<FoodItemModel> mockData() {
    return [
      FoodItemModel(id: 1, name: "Pizza", description: "Cheese Pizza", price: 8.99),
      FoodItemModel(id: 2, name: "Burger", description: "Beef Burger", price: 5.99),
      FoodItemModel(id: 3, name: "Sushi", description: "Salmon Sushi", price: 12.99),
    ];
  }
}
