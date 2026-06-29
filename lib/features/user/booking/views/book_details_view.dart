import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:user_app/core/shared_widgets/animated_entrance.dart';
import 'package:user_app/core/helper/app_navigator.dart';
import 'package:user_app/features/user/booking/cubits/cancel_booking/cancel_booking_cubit.dart';
import 'package:user_app/features/user/booking/cubits/cancel_booking/cancel_booking_state.dart';
import 'package:user_app/features/user/booking/data/models/booking_model.dart';
import 'package:user_app/features/user/payment/views/checkout_view.dart';
import 'package:user_app/features/views/main_layout.dart';

class BookingDetailsView extends StatelessWidget {
  final BookingModel booking;

  const BookingDetailsView({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CancelBookingCubit(),
      child: Scaffold(
        backgroundColor: const Color(0xfffdfbf7),
        appBar: AppBar(
          backgroundColor: const Color(0xfffdfbf7),
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Color(0xff1a1a1a),
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Booking Details',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xff1a1a1a),
              letterSpacing: 0.5,
            ),
          ),
          centerTitle: true,
        ),
        body: BlocListener<CancelBookingCubit, CancelBookingState>(
          listener: (context, state) {
            if (state is CancelBookingSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
              MyNavigator.goto(
                context,
                MainLayout(),
                type: NavigatorType.pushAndRemoveUntil,
              );
            } else if (state is CancelBookingError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedEntrance(
                          index: 1,
                          child: BookingDetailHeader(booking: booking),
                        ),
                        const SizedBox(height: 24),
                        AnimatedEntrance(
                          index: 2,
                          child: BookingInfoSection(booking: booking),
                        ),
                        const SizedBox(height: 24),
                        AnimatedEntrance(
                          index: 3,
                          child: PriceBreakdownSection(booking: booking),
                        ),
                      ],
                    ),
                  ),
                ),
                BookingActionButtons(booking: booking),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BookingDetailHeader extends StatelessWidget {
  final BookingModel booking;

  const BookingDetailHeader({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child:
                booking.product?.image != null &&
                    booking.product!.image!.startsWith('http')
                ? Image.network(
                    booking.product!.image!,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 80,
                    height: 80,
                    color: const Color(0xfff1f3f5),
                    child: const Icon(
                      Icons.flight_outlined,
                      color: Color(0xffadb5bd),
                      size: 32,
                    ),
                  ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.product?.name ?? 'Package Trip Tour',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff1a1a1a),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  booking.product?.company?.name ?? 'Global Transport',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xff868e96),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BookingInfoSection extends StatelessWidget {
  final BookingModel booking;

  const BookingInfoSection({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'BOOKING INFORMATION',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: Color(0xffadb5bd),
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 16),
          DetailRow(
            label: 'Booking ID',
            value: '#${booking.id?.substring(0, 8) ?? 'N/A'}',
          ),
          DetailRow(label: 'Booking Type', value: booking.bookingType ?? 'N/A'),
          DetailRow(
            label: 'Quantity',
            value: '${booking.quantity ?? 1} Person',
          ),
          DetailRow(
            label: 'Booking Date',
            value: booking.createdAt != null
                ? DateFormat('dd MMM yyyy, hh:mm a').format(booking.createdAt!)
                : 'N/A',
          ),
          DetailRow(
            label: 'Payment Status',
            value: booking.paymentStatus ?? 'Pending',
            isStatus: true,
          ),
          DetailRow(
            label: 'Booking Status',
            value: booking.bookingStatus ?? 'Pending',
            isStatus: true,
          ),
        ],
      ),
    );
  }
}

class PriceBreakdownSection extends StatelessWidget {
  final BookingModel booking;

  const PriceBreakdownSection({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PRICE BREAKDOWN',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: Color(0xffadb5bd),
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 16),
          PriceRow(
            label: 'Subtotal Price',
            value: '${booking.totalPrice ?? 0} EGP',
          ),
          if (booking.coupon != null) ...[
            PriceRow(
              label: 'Promo Code (${booking.coupon!.code})',
              value: '- ${booking.discountAmount ?? 0} EGP',
              isDiscount: true,
            ),
          ],
          if (booking.earnedPoints != null && booking.earnedPoints! > 0) ...[
            PriceRow(
              label: 'Earned Points',
              value: '+${booking.earnedPoints} Pts',
              isPoints: true,
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Divider(color: Color(0xfff1f3f5), height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1a1a1a),
                ),
              ),
              Text(
                '${booking.finalPrice ?? booking.totalPrice ?? 0} EGP',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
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

class BookingActionButtons extends StatelessWidget {
  final BookingModel booking;

  const BookingActionButtons({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final bool isCancelled =
        booking.bookingStatus?.toLowerCase() == 'cancelled';
    final bool isPayed = booking.paymentStatus?.toLowerCase() == 'paid';

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: BlocBuilder<CancelBookingCubit, CancelBookingState>(
        builder: (context, state) {
          if (state is CancelBookingLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xff228be6)),
              ),
            );
          }

          return Row(
            children: [
              if (!isCancelled && !isPayed) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => CancelBookingCubit.get(
                      context,
                    ).cancelBooking(bookingId: booking.id!),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(
                        color: Color(0xfffa5252),
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Cancel Booking',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xfffa5252),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
              ],
              Expanded(
                child: ElevatedButton(
                  onPressed: isCancelled
                      ? null
                      : isPayed
                      ? null
                      : () {
                          MyNavigator.goto(
                            context,
                            CheckoutView(bookingModel: booking),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff228be6),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: const Color(0xffe9ecef),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    isCancelled
                        ? 'Cancelled'
                        : isPayed
                        ? "Paid"
                        : 'Proceed to Payment',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: isCancelled || isPayed
                          ? const Color(0xffadb5bd)
                          : Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isStatus;

  const DetailRow({
    super.key,
    required this.label,
    required this.value,
    this.isStatus = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xff868e96),
              fontWeight: FontWeight.w500,
            ),
          ),
          if (isStatus)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color:
                    value.toLowerCase() == 'paid' ||
                        value.toLowerCase() == 'confirmed'
                    ? const Color(0xffe6fcf5)
                    : value.toLowerCase() == 'pending'
                    ? const Color(0xfffff9db)
                    : const Color(0xfffff5f5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                value.toUpperCase(),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color:
                      value.toLowerCase() == 'paid' ||
                          value.toLowerCase() == 'confirmed'
                      ? const Color(0xff0ca678)
                      : value.toLowerCase() == 'pending'
                      ? const Color(0xfff59f00)
                      : const Color(0xfffa5252),
                ),
              ),
            )
          else
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xff343a40),
              ),
            ),
        ],
      ),
    );
  }
}

class PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isDiscount;
  final bool isPoints;

  const PriceRow({
    super.key,
    required this.label,
    required this.value,
    this.isDiscount = false,
    this.isPoints = false,
  });

  @override
  Widget build(BuildContext context) {
    Color valueColor = const Color(0xff495057);
    if (isDiscount) valueColor = const Color(0xff40c057);
    if (isPoints) valueColor = const Color(0xfffab005);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xff868e96),
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isDiscount || isPoints
                  ? FontWeight.bold
                  : FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}
