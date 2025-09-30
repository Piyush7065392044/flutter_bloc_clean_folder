import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repositories/food_repository.dart';
import 'domain/usecases/get_food_items.dart';
import 'presentation/bloc/food_order_bloc.dart';
import 'presentation/bloc/food_order_event.dart';
import 'presentation/pages/food_order_page.dart';

void main() {
  final repository = FoodRepository();
  final useCase = GetFoodItems(repository);

  runApp(MyApp(useCase: useCase));
}

class MyApp extends StatelessWidget {
  final GetFoodItems useCase;

  const MyApp({super.key, required this.useCase});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Order App',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: BlocProvider(
        create: (_) => FoodOrderBloc(useCase),
        child: FoodOrderPage(),
      ),
    );
  }
}
