import '../../data/models/food_item_model.dart';
import '../../data/repositories/food_repository.dart';

class GetFoodItems {
  final FoodRepository repository;

  GetFoodItems(this.repository);

  Future<List<FoodItemModel>> call() async {
    return await repository.fetchFoodItems();
  }
}
