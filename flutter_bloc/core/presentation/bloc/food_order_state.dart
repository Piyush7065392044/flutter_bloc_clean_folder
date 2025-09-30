import 'package:equatable/equatable.dart';
import '../../data/models/food_item_model.dart';

abstract class FoodOrderState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FoodOrderInitial extends FoodOrderState {}
class FoodOrderLoading extends FoodOrderState {}
class FoodOrderLoaded extends FoodOrderState {
  final List<FoodItemModel> items;

  FoodOrderLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class FoodOrderError extends FoodOrderState {
  final String message;

  FoodOrderError(this.message);

  @override
  List<Object?> get props => [message];
}
