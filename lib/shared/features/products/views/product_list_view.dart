// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../auth/cubit/auth_cubit.dart';
// import '../../auth/cubit/auth_state.dart';
// import '../cubit/product_cubit.dart';
// import '../cubit/product_state.dart';

// class ProductListView extends StatelessWidget {
//   const ProductListView({super.key});

//   @override
//   Widget build(BuildContext context) {

//     return BlocBuilder<ProductCubit, ProductState>(
//       builder: (context, state) {
//         if (state is ProductLoading) {
//           return const Center(child: CircularProgressIndicator());
//         }

   

//           if (displayedProducts.isEmpty) {
//             return const Center(child: Text("No products available for you."));
//           }

//           return ListView.builder(
//             itemCount: displayedProducts.length,
//             itemBuilder: (context, index) {
//               final product = displayedProducts[index];

//               return Card(
//                 margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 elevation: 3,
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 8.0),
//                   child: ListTile(
//                     leading: const Icon(
//                       Icons.shopping_bag,
//                       color: Colors.indigo,
//                       size: 40,
//                     ),
//                     title: Text(
//                       product.name,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                       ),
//                     ),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const SizedBox(height: 4),
//                         Text(
//                           "${product.price} EGP",
//                           style: const TextStyle(
//                             color: Colors.green,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     ),
//                     trailing:
//                         (currentUser != null && currentUser.role == 'admin')
//                             ? IconButton(
//                                 icon:
//                                     const Icon(Icons.delete, color: Colors.red),
//                                 onPressed: () {
//                                   context.read<ProductCubit>().deleteProduct(
//                                         product.id,
//                                         currentUser.name,
//                                       );
//                                 },
//                               )
//                             : null,
//                   ),
//                 ),
//               );
//             },
//           );
//         }

//         return const Center(child: Text("Something went wrong!"));
//       },
//     );
//   }
// }
