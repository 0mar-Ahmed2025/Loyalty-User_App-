import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/core/shared_widgets/animated_entrance.dart';
import 'package:user_app/core/shared_widgets/animated_pressable.dart';
import 'package:user_app/features/auth/login/data/model/user_model.dart';
import 'package:user_app/features/user/booking/views/bookings_view.dart';
import 'package:user_app/features/user/profile/cubits/get_my_profile/get_my_profile_cubit.dart';
import 'package:user_app/features/user/profile/cubits/get_my_profile/get_my_profile_state.dart';
import 'package:user_app/features/user/transactions/views/transactions_history_view.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit()..getUserProfile(),
      child: Scaffold(
        backgroundColor: const Color(0xfffdfbf7),
        appBar: AppBar(
          backgroundColor: const Color(0xfffdfbf7),
          elevation: 0,
          scrolledUnderElevation: 0,
          title: const Text(
            'Profile',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xff1a1a1a),
              letterSpacing: 0.5,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(
                Icons.settings_outlined,
                color: Color(0xff1a1a1a),
              ),
              onPressed: () {},
            ),
          ],
        ),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xff228be6)),
                ),
              );
            } else if (state is ProfileError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.error,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () =>
                          ProfileCubit.get(context).getUserProfile(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff1a1a1a),
                      ),
                      child: const Text(
                        'Retry',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is ProfileSuccess) {
              final user = state.user;
              return SafeArea(
                child: RefreshIndicator(
                  onRefresh: () => ProfileCubit.get(context).getUserProfile(),
                  color: const Color(0xff228be6),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        AnimatedEntrance(
                          index: 1,
                          child: ProfileHeaderSection(user: user),
                        ),
                        const SizedBox(height: 24),
                        AnimatedEntrance(
                          index: 2,
                          child: ProfilePointsDashboard(user: user),
                        ),
                        const SizedBox(height: 24),
                        AnimatedEntrance(
                          index: 3,
                          child: const ProfileMenuSection(),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class ProfileHeaderSection extends StatelessWidget {
  final UserModel user;
  const ProfileHeaderSection({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff070d18).withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Color(0xffe9ecef),
                child: Image.network(
                  user.photo!,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.insert_page_break_outlined),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Color(0xff228be6),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.camera_alt_rounded,
                size: 16,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          user.name ?? 'N/A',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xff1a1a1a),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          user.email ?? 'N/A',
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xff868e96),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class ProfilePointsDashboard extends StatelessWidget {
  final UserModel user;
  const ProfilePointsDashboard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff070d18).withOpacity(0.02),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.stars_rounded,
                color: Color(0xfffab005),
                size: 22,
              ),
              const SizedBox(width: 8),
              const Text(
                'Loyalty Points',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1a1a1a),
                ),
              ),
              const Spacer(),
              Text(
                'Total: ${user.totalPoints ?? 0}',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xff868e96),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Color(0xfff1f3f5), height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildPointItem(
                label: 'Available Balance',
                points: '${user.availablePoints ?? 0}',
                color: const Color(0xff0ca678),
              ),
              Container(width: 1, height: 35, color: const Color(0xfff1f3f5)),
              _buildPointItem(
                label: 'Pending Points',
                points: '${user.pendingPoints ?? 0}',
                color: const Color(0xfff59f00),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPointItem({
    required String label,
    required String points,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          points,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xff868e96),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff070d18).withOpacity(0.02),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          ProfileMenuItem(
            icon: Icons.bookmark_border_rounded,
            title: 'My Bookings',
            subtitle: 'View and manage your bookings',
            iconColor: const Color(0xff228be6),
            backgroundColor: const Color(0xffe7f5ff),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BookingsView()),
              );
            },
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(color: Color(0xfff1f3f5), height: 1),
          ),
          ProfileMenuItem(
            icon: Icons.history_rounded,
            title: 'Transaction History',
            subtitle: 'Track your payments and operations',
            iconColor: const Color(0xff40c057),
            backgroundColor: const Color(0xffebfbee),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TransactionHistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color backgroundColor;
  final VoidCallback onTap;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedPressable(
      onTap: onTap,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: iconColor, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xff343a40),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xffadb5bd),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 16,
          color: Color(0xffdee2e6),
        ),
      ),
    );
  }
}
