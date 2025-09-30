import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/food_order_bloc.dart';
import '../bloc/food_order_event.dart';
import '../bloc/food_order_state.dart';
import '../../widgets/food_card.dart';

class FoodOrderPage extends StatelessWidget {
  const FoodOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Order Food")),
      body: BlocBuilder<FoodOrderBloc, FoodOrderState>(
        builder: (context, state) {
          if (state is FoodOrderLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is FoodOrderLoaded) {
            return ListView.builder(
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                return FoodCard(item: state.items[index]);
              },
            );
          } else if (state is FoodOrderError) {
            return Center(child: Text(state.message));
          }
          return Center(child: ElevatedButton(
            onPressed: () {
              context.read<FoodOrderBloc>().add(LoadFoodItems());
            },
            child: Text("Load Food Items"),
          ));
        },
      ),
    );
  }
}
