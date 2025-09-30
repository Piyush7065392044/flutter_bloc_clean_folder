import 'package:flutter_bloc/flutter_bloc.dart';
import 'food_order_event.dart';
import 'food_order_state.dart';
import '../../domain/usecases/get_food_items.dart';

class FoodOrderBloc extends Bloc<FoodOrderEvent, FoodOrderState> {
  final GetFoodItems getFoodItems;

  FoodOrderBloc(this.getFoodItems) : super(FoodOrderInitial()) {
    on<LoadFoodItems>((event, emit) async {
      emit(FoodOrderLoading());
      try {
        final items = await getFoodItems();
        emit(FoodOrderLoaded(items));
      } catch (e) {
        emit(FoodOrderError("Failed to load food items"));
      }
    });
  }
}
