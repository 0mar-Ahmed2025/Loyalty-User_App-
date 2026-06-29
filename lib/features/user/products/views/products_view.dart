import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/core/shared_widgets/animated_entrance.dart';
import 'package:user_app/core/helper/app_pop_up.dart';
import 'package:user_app/features/user/products/cubit/products_cubit.dart';
import 'package:user_app/features/user/products/cubit/products_state.dart';
import 'package:user_app/features/user/products/widget/product_item.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetProductsCubit()..getAllProducts(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("All Products"),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        body: BlocConsumer<GetProductsCubit, ProductsState>(
          listener: (context, state) {
            if (state is ProductsError) {
              SnackBarPopUp().show(
                context: context,
                message: state.errorMsg,
                state: PopUpState.error,
              );
            }
          },
          builder: (context, state) {
            var cubit = GetProductsCubit.get(context);

            if (state is ProductsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ProductsError && cubit.products.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      state.errorMsg,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => cubit.getAllProducts(),
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              );
            }

            if (cubit.products.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.airplane_ticket_outlined,
                      size: 64,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 16),
                    Text(
                      "No products found!",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () => cubit.getAllProducts(),
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16),
                itemCount: cubit.products.length,
                itemBuilder: (context, index) {
                  return AnimatedEntrance(
                    index: index,
                    child: ProductItem(product: cubit.products[index]),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
