// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/shared/features/auth/cubit/auth_cubit.dart';
import 'package:user_app/shared/features/auth/cubit/auth_state.dart';
import 'package:user_app/shared/features/categories/cubit/category_cubit.dart';
import 'package:user_app/shared/features/categories/cubit/category_state.dart';
import 'package:user_app/shared/models/category_model.dart';
import 'package:uuid/uuid.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthCubit>().state;
    final currentUser = (authState is Authenticated) ? authState.user : null;

    return Scaffold(
      body: BlocBuilder<CategoryCubit, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CategoryLoaded) {
            final myCategories = currentUser != null
                ? state.categories
                      .where((cat) => cat.adminId == currentUser.id)
                      .toList()
                : state.categories;

            if (myCategories.isEmpty) {
              return Center(
                child: Text(
                  "No categories added yet.",
                  style: TextStyle(color: Colors.grey[650]),
                ),
              );
            }
            return ListView.builder(
              itemCount: myCategories.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final category = myCategories[index];
                return CategoryItemBuilder(category: category);
              },
            );
          }
          return const Center(child: Text("Error loading categories"));
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () =>
            _showAddCategoryBottomSheet(context, currentUser?.id ?? ''),
      ),
    );
  }

  void _showAddCategoryBottomSheet(BuildContext context, String adminId) {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          top: 24,
          left: 24,
          right: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Create New Category",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: "Category Name (e.g., Electronics)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (controller.text.isNotEmpty) {
                    final newCategory = CategoryModel(
                      id: const Uuid().v4(),
                      name: controller.text,
                      adminId: adminId,
                    );
                    context.read<CategoryCubit>().addCategory(newCategory);
                    Navigator.pop(context);
                  }
                },
                child: const Text(
                  "Save Category",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryItemBuilder extends StatelessWidget {
  const CategoryItemBuilder({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.indigo[50],
          child: Icon(Icons.category_rounded, color: Colors.indigo[700]),
        ),
        title: Text(
          category.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 14,
          color: Colors.grey,
        ),
      ),
    );
  }
}
