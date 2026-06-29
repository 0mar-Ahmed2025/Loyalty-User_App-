import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/core/helper/app_navigator.dart';
import 'package:user_app/core/shared_widgets/animated_entrance.dart';
import 'package:user_app/features/auth/login/cubit/login_cubit.dart';
import 'package:user_app/features/auth/login/view/login_bottom_sheet.dart';
import 'package:user_app/features/user/booking/views/booking_confirmation_view.dart';
import 'package:user_app/features/user/products/data/model/product_model.dart';

class ProductDetailsView extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsView({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (product.image != null)
              Hero(
                tag: 'product-image-${product.id}',
                child: Image.network(
                  product.image!,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 250,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.broken_image,
                      size: 50,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedEntrance(
                    index: 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.name ?? '',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          '${product.price ?? 0} EGP',
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  if (product.fromLocation != null ||
                      product.toLocation != null) ...[
                    AnimatedEntrance(
                      index: 2,
                      child: Row(
                        children: [
                          const Icon(Icons.flight_takeoff, color: Colors.blue),
                          const SizedBox(width: 5),
                          Text(
                            product.fromLocation ?? 'Unknown',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: Icon(
                              Icons.arrow_forward,
                              size: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const Icon(Icons.flight_land, color: Colors.blue),
                          const SizedBox(width: 5),
                          Text(
                            product.toLocation ?? 'Unknown',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 30),
                  ],

                  if (product.company != null) ...[
                    AnimatedEntrance(
                      index: 3,
                      child: Row(
                        children: [
                          if (product.company!.logo != null)
                            CircleAvatar(
                              backgroundImage: NetworkImage(
                                product.company!.logo!,
                              ),
                              radius: 20,
                            ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Company',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                product.company!.name ?? 'N/A',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 30),
                  ],

                  if (product.category != null) ...[
                    AnimatedEntrance(
                      index: 4,
                      child: Row(
                        children: [
                          const Icon(Icons.category, color: Colors.orange),
                          const SizedBox(width: 10),
                          Text(
                            'Category: ${product.category!.name ?? "N/A"}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 30),
                  ],

                  if (product.points != null) ...[
                    AnimatedEntrance(
                      index: 5,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.amber.withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildPointItem(
                              'Base Points',
                              product.points!.basePoints ?? 0,
                            ),
                            _buildPointItem(
                              'Bonus Points',
                              product.points!.bonusPoints ?? 0,
                            ),
                            _buildPointItem(
                              'Total Points',
                              product.points!.totalPoints ?? 0,
                              isTotal: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(height: 30),
                  ],

                  AnimatedEntrance(
                    index: 6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Description',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product.description ??
                              'No description available for this product.',
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (modalContext) => BlocProvider(
                  create: (context) => LoginCubit(),
                  child: LoginBottomSheet(
                    onSuccessLogin: (user) {
                      MyNavigator.goto(
                        context,
                        BookingConfirmationScreen(user: user, product: product),
                      );
                    },
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
            ),
            child: const Text(
              'Book Now',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPointItem(String label, num value, {bool isTotal = false}) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
        const SizedBox(height: 4),
        Text(
          '$value',
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: FontWeight.bold,
            color: isTotal ? Colors.amber[800] : Colors.black,
          ),
        ),
      ],
    );
  }
}
