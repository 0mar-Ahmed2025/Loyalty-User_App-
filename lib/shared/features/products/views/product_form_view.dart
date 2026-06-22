import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/shared/features/auth/cubit/auth_cubit.dart';
import 'package:user_app/shared/features/auth/cubit/auth_state.dart';
import 'package:user_app/shared/features/products/cubit/product_cubit.dart';
import 'package:user_app/shared/models/product_model.dart';

import 'package:uuid/uuid.dart';

class ProductFormView extends StatelessWidget {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  ProductFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Product"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Product Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Price",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                final state = context.read<AuthCubit>().state;
                if (state is Authenticated) {
                  final newProduct = ProductModel(
                    id: const Uuid().v4(),
                    name: _nameController.text,
                    price: double.tryParse(_priceController.text) ?? 0.0,
                    adminId: state.user.id,
                  );
                  context.read<ProductCubit>().saveProduct(
                    newProduct,
                    state.user.name,
                  );
                  Navigator.pop(context);
                }
              },
              child: const Text(
                "Save Product",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
