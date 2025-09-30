import 'package:equatable/equatable.dart';

abstract class FoodOrderEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadFoodItems extends FoodOrderEvent {}
