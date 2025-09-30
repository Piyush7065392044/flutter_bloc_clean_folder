// lib/presentation/bloc/food_order_event.dart
import 'package:equatable/equatable.dart';

/// Base class for all Food Order events
abstract class FoodOrderEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Event to load all food items
class LoadFoodItems extends FoodOrderEvent {}
