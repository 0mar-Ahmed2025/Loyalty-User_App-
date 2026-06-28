import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:user_app/core/cache/cache_helper.dart';
import 'package:user_app/core/network/api_helper.dart';
import 'package:user_app/features/views/main_layout.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  await APIHelper.init();
  String? token = CacheHelper.getValue('accessToken');

  runApp(MyApp(isLoggedIn: token != null));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.isLoggedIn = false});
  final bool isLoggedIn;
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      builder: (context, widget) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: MainLayout(),
        );
      },
    );
  }
}
