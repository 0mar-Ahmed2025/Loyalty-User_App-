import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:user_app/core/shared_widgets/fade_indexed_stack.dart';
import 'package:user_app/features/user/products/views/products_view.dart';
import 'package:user_app/features/user/profile/views/profile_view.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _pages = [const ProductsView(), const ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeIndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20.r,
              offset: Offset(0, -5.h),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey[400],
          selectedFontSize: 12.sp,
          unselectedFontSize: 12.sp,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: AnimatedScale(
                scale: _currentIndex == 0 ? 1.15 : 1.0,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutBack,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 4.h),
                  child: Icon(Icons.home_rounded, size: 26.r),
                ),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: AnimatedScale(
                scale: _currentIndex == 1 ? 1.15 : 1.0,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutBack,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 4.h),
                  child: Icon(Icons.person, size: 26.r),
                ),
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
