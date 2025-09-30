import '../models/food_item_model.dart';

class FoodRepository {
  Future<List<FoodItemModel>> fetchFoodItems() async {
    await Future.delayed(Duration(seconds: 1)); // simulate network delay
    return FoodItemModel.mockData();
  }
}
