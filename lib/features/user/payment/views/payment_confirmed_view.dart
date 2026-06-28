// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:user_app/features/user/booking/data/models/booking_model.dart';

class PaymentConfirmedView extends StatelessWidget {
  final BookingModel booking;

  const PaymentConfirmedView({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffdfbf7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(flex: 2),
              const PaymentSuccessHeader(),
              const Spacer(flex: 1),
              PaymentDetailsCard(
                transactionId: "1010040404040400705470",
                bookingId: booking.id!,
                amount: 10,
              ),
              const Spacer(flex: 3),
              const ConfirmationActionButtons(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class PaymentSuccessHeader extends StatelessWidget {
  const PaymentSuccessHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xffe6fcf5),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xff0ca678).withOpacity(0.1),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.check_circle_rounded,
            size: 64,
            color: Color(0xff0ca678),
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          'Payment Confirmed!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: Color(0xff1a1a1a),
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Your booking has been successfully processed.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Color(0xff868e96),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class PaymentDetailsCard extends StatelessWidget {
  final String transactionId;
  final String bookingId;
  final double amount;

  const PaymentDetailsCard({
    super.key,
    required this.transactionId,
    required this.bookingId,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TRANSACTION SUMMARY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: Color(0xffadb5bd),
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 20),
          ConfirmationDetailRow(
            label: 'Transaction ID',
            value: '#${transactionId.substring(0, 12)}',
          ),
          ConfirmationDetailRow(
            label: 'Booking ID',
            value: '#${bookingId.substring(0, 8)}',
          ),
          ConfirmationDetailRow(
            label: 'Payment Date',
            value: DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.now()),
          ),
          ConfirmationDetailRow(
            label: 'Payment Method',
            value: 'Digital Wallet',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Divider(color: Color(0xfff1f3f5), height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Amount Paid',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1a1a1a),
                ),
              ),
              Text(
                '${amount.toStringAsFixed(2)} EGP',
                style: const TextStyle(
                  fontSize: 18,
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

class ConfirmationDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const ConfirmationDetailRow({
    super.key,
    required this.label,
    required this.value,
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

class ConfirmationActionButtons extends StatelessWidget {
  const ConfirmationActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff1a1a1a),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'Back to Home',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: Color(0xffdee2e6), width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'View Booking Details',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xff495057),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
