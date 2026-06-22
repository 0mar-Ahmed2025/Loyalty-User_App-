import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/firebase_options.dart';
import 'package:user_app/shared/features/admin_management/cubits/users/user_cubit.dart';
import 'package:user_app/shared/features/auth/cubit/auth_cubit.dart';
import 'package:user_app/shared/features/categories/cubit/category_cubit.dart';
import 'package:user_app/shared/features/products/cubit/product_cubit.dart';
import 'package:user_app/shared/repos/auth_repo.dart';
import 'package:user_app/shared/repos/category_repo.dart';
import 'package:user_app/shared/repos/log_repo.dart';
import 'package:user_app/shared/repos/product_repo.dart';
import 'package:user_app/shared/repos/user_repo.dart';
import 'package:user_app/user_app/views/user_dashboard_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AuthRepo.init();

  runApp(const UserApp());
}

class UserApp extends StatelessWidget {
  const UserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthCubit(AuthRepo())..checkAuthStatus(),
        ),
        BlocProvider(
          create: (context) => CategoryCubit(CategoryRepo())..fetchCategories(),
        ),
        BlocProvider(
          create: (context) =>
              ProductCubit(ProductRepo(), LogRepo())..fetchProducts(),
        ),
        BlocProvider(
          create: (context) => UserCubit(UserRepo())..fetchUsers(),
        ),
      ],
      child: MaterialApp(
        title: 'User App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        home: const UserDashboardView(),
      ),
    );
  }
}
