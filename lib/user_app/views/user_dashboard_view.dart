// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/shared/features/categories/cubit/category_cubit.dart';
import 'package:user_app/shared/features/categories/cubit/category_state.dart';
import 'package:user_app/shared/models/category_model.dart';
import 'package:user_app/user_app/views/category_products_view.dart';

class UserDashboardView extends StatelessWidget {
  const UserDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "Explore Categories",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: RefreshIndicator(
        color: Colors.teal,
        onRefresh: () => context.read<CategoryCubit>().fetchCategories(),
        child: BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, categoryState) {
            if (categoryState is CategoryLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.teal),
              );
            } else if (categoryState is CategoryLoaded) {
              final categories = categoryState.categories;

              if (categories.isEmpty) {
                return ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.25),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.category_outlined,
                            size: 80,
                            color: Colors.teal.withOpacity(0.4),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "No Categories Found",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey[700],
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Categories added by admins will appear here.",
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            "Pull down to refresh",
                            style: TextStyle(color: Colors.teal, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }

              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: GridView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: categories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return _CategoryCard(category: category, index: index);
                  },
                ),
              );
            } else {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.3),
                  const Center(
                    child: Text(
                      "Something went wrong fetching categories.\nPull down to retry.",
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.index});
  final CategoryModel category;
  final int index;

  @override
  Widget build(BuildContext context) {
    // Curated list of colors for category cards to make them vibrant and premium
    final List<Color> cardColors = [
      Colors.teal[400]!,
      Colors.indigo[400]!,
      Colors.cyan[400]!,
      Colors.amber[600]!,
      Colors.deepOrange[400]!,
      Colors.purple[400]!,
      Colors.blue[400]!,
      Colors.green[400]!,
    ];
    final color = cardColors[index % cardColors.length];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.08), width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CategoryProductsView(category: category),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getCategoryIcon(category.name),
                    color: color,
                    size: 28,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Explore items",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('tech') ||
        lower.contains('electr') ||
        lower.contains('phone')) {
      return Icons.devices_other_rounded;
    } else if (lower.contains('cloth') ||
        lower.contains('wear') ||
        lower.contains('fashion')) {
      return Icons.checkroom_rounded;
    } else if (lower.contains('food') ||
        lower.contains('grocery') ||
        lower.contains('eat')) {
      return Icons.local_grocery_store_rounded;
    } else if (lower.contains('book') ||
        lower.contains('read') ||
        lower.contains('educat')) {
      return Icons.menu_book_rounded;
    } else if (lower.contains('home') || lower.contains('furnit')) {
      return Icons.chair_rounded;
    } else if (lower.contains('sport') || lower.contains('fit')) {
      return Icons.sports_baseball_rounded;
    } else if (lower.contains('toy') || lower.contains('game')) {
      return Icons.sports_esports_rounded;
    }
    return Icons.category_rounded;
  }
}
