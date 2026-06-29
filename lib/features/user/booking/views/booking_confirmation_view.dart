import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/core/shared_widgets/animated_entrance.dart';
import 'package:user_app/core/helper/app_navigator.dart';
import 'package:user_app/core/helper/app_pop_up.dart';
import 'package:user_app/features/auth/login/data/model/user_model.dart';
import 'package:user_app/features/user/booking/cubits/create_booking/create_booking_cubit.dart';
import 'package:user_app/features/user/booking/cubits/create_booking/create_booking_state.dart';
import 'package:user_app/features/user/products/data/model/product_model.dart';
import 'package:user_app/features/views/main_layout.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final ProductModel product;
  final UserModel user;

  const BookingConfirmationScreen({
    super.key,
    required this.product,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateBookingCubit(),
      child: Scaffold(
        backgroundColor: const Color(0xfff8f9fa),
        appBar: AppBar(
          title: const Text(
            'Confirm Your Booking',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: BlocConsumer<CreateBookingCubit, CreateBookingState>(
          listener: (context, state) {
            if (state is CreateBookingError) {
              SnackBarPopUp().show(
                context: context,
                message: state.error,
                state: PopUpState.error,
              );
            } else if (state is CreateBookingSuccess) {
              SnackBarPopUp().show(
                context: context,
                message: "Booking Created Successfully",
                state: PopUpState.success,
              );
              MyNavigator.goto(
                context,
                MainLayout(),
                type: NavigatorType.pushAndRemoveUntil,
              );
            }
          },
          builder: (context, state) {
            var cubit = CreateBookingCubit.get(context);
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AnimatedEntrance(
                    index: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitle(title: 'Passenger Information'),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                  AnimatedEntrance(
                    index: 2,
                    child: UserInfoCard(user: user),
                  ),
                  const SizedBox(height: 24),
                  const AnimatedEntrance(
                    index: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitle(title: 'Trip Details'),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                  AnimatedEntrance(
                    index: 4,
                    child: ProductSummaryCard(product: product),
                  ),
                  const SizedBox(height: 24),
                  const AnimatedEntrance(
                    index: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitle(title: 'Payment Summary'),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                  AnimatedEntrance(
                    index: 6,
                    child: PriceBreakdownCard(product: product),
                  ),
                  const SizedBox(height: 20),
                  AnimatedEntrance(
                    index: 7,
                    child: state is CreateBookingLoading
                        ? const Center(child: CircularProgressIndicator())
                        : ConfirmBookingButton(
                            onPressed: () {
                              cubit.createBooking(productId: product.id!);
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xff1a1a1a),
        letterSpacing: 0.5,
      ),
    );
  }
}

class UserInfoCard extends StatelessWidget {
  final UserModel user;

  const UserInfoCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          InfoRow(
            icon: Icons.person_outline,
            label: 'Full Name',
            value: user.name ?? 'N/A',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0),
            child: Divider(height: 1, color: Color(0xfff1f3f5)),
          ),
          InfoRow(
            icon: Icons.email_outlined,
            label: 'Email Address',
            value: user.email ?? 'N/A',
          ),
        ],
      ),
    );
  }
}

class ProductSummaryCard extends StatelessWidget {
  final ProductModel product;

  const ProductSummaryCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (product.image != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    product.image!,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 70,
                      height: 70,
                      color: const Color(0xffe9ecef),
                      child: const Icon(
                        Icons.image_not_supported,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffe7f5ff),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        product.category?.name?.toUpperCase() ?? 'FLIGHT',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff228be6),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      product.name ?? 'Trip Destination',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff212529),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16.0),
            child: Divider(height: 1, color: Color(0xfff1f3f5)),
          ),
          RouteSection(
            from: product.fromLocation ?? 'Source',
            to: product.toLocation ?? 'Destination',
          ),
          if (product.company != null) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Divider(height: 1, color: Color(0xfff1f3f5)),
            ),
            CompanyRow(
              name: product.company!.name ?? 'N/A',
              logoUrl: product.company!.logo,
            ),
          ],
        ],
      ),
    );
  }
}

class PriceBreakdownCard extends StatelessWidget {
  final ProductModel product;

  const PriceBreakdownCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          PriceRow(
            label: 'Ticket Base Fare',
            value: '${product.price ?? 0} EGP',
          ),
          if (product.points != null) ...[
            const SizedBox(height: 12),
            PriceRow(
              label: 'Earned Reward Points',
              value: '+${product.points!.totalPoints ?? 0} PTS',
              isPoints: true,
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14.0),
            child: Divider(height: 1, color: Color(0xfff1f3f5)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff212529),
                ),
              ),
              Text(
                '${product.price ?? 0} EGP',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff228be6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ConfirmBookingButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ConfirmBookingButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).padding.bottom + 12,
        top: 12,
      ),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff228be6),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: const Text(
          'Confirm & Pay Now',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xfff8f9fa),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xff495057), size: 20),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Color(0xff868e96)),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xff212529),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class RouteSection extends StatelessWidget {
  final String from;
  final String to;

  const RouteSection({super.key, required this.from, required this.to});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'From',
                style: TextStyle(fontSize: 11, color: Color(0xff868e96)),
              ),
              const SizedBox(height: 4),
              Text(
                from,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff212529),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Color(0xffced4da),
                  shape: BoxShape.circle,
                ),
              ),
              Container(width: 40, height: 1, color: const Color(0xffced4da)),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.0),
                child: Icon(
                  Icons.flight_takeoff,
                  color: Color(0xff228be6),
                  size: 18,
                ),
              ),
              Container(width: 40, height: 1, color: const Color(0xffced4da)),
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Color(0xffced4da),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'To',
                style: TextStyle(fontSize: 11, color: Color(0xff868e96)),
              ),
              const SizedBox(height: 4),
              Text(
                to,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff212529),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CompanyRow extends StatelessWidget {
  final String name;
  final String? logoUrl;

  const CompanyRow({super.key, required this.name, this.logoUrl});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (logoUrl != null) ...[
          CircleAvatar(
            backgroundImage: NetworkImage(logoUrl!),
            radius: 14,
            backgroundColor: const Color(0xfff8f9fa),
          ),
          const SizedBox(width: 10),
        ],
        Text(
          name,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xff495057),
          ),
        ),
      ],
    );
  }
}

class PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isPoints;

  const PriceRow({
    super.key,
    required this.label,
    required this.value,
    this.isPoints = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Color(0xff495057)),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isPoints ? const Color(0xfffcc419) : const Color(0xff212529),
          ),
        ),
      ],
    );
  }
}
