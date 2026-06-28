// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/user/booking/data/models/booking_model.dart';
import 'package:user_app/features/user/payment/cubits/create_payment/create_payment_cubit.dart';
import 'package:user_app/features/user/payment/cubits/create_payment/create_payment_state.dart';
import 'package:user_app/features/user/payment/views/payment_confirmed_view.dart';

class CheckoutView extends StatelessWidget {
  final BookingModel bookingModel;

  const CheckoutView({super.key, required this.bookingModel});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreatePaymentCubit(),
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
            'Checkout',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xff1a1a1a),
              letterSpacing: 0.5,
            ),
          ),
          centerTitle: true,
        ),
        body: BlocListener<CreatePaymentCubit, CreatePaymentState>(
          listener: (context, state) {
            if (state is CreatePaymentSuccess) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      PaymentConfirmedView(booking: bookingModel),
                ),
              );
            } else if (state is CreatePaymentError) {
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
                        const PaymentMethodsSection(),
                        const SizedBox(height: 24),
                        CheckoutSummaryCard(
                          bookingId: bookingModel.id!,
                          amount: bookingModel.finalPrice!.toDouble(),
                        ),
                      ],
                    ),
                  ),
                ),
                ConfirmPaymentButton(bookingId: bookingModel.id!),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PaymentMethodsSection extends StatelessWidget {
  const PaymentMethodsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'SELECT PAYMENT METHOD',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: Color(0xffadb5bd),
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xff228be6),
              width: 1.5,
            ), // محددة كافتراضية
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xffe7f5ff),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_rounded,
                  color: Color(0xff228be6),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Digital Wallet',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1a1a1a),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Pay via Instapay or Vodafone Cash',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xff868e96),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.check_circle_rounded,
                color: Color(0xff228be6),
                size: 22,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CheckoutSummaryCard extends StatelessWidget {
  final String bookingId;
  final double amount;

  const CheckoutSummaryCard({
    super.key,
    required this.bookingId,
    required this.amount,
  });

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
            'ORDER SUMMARY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: Color(0xffadb5bd),
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Booking ID',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xff868e96),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '#${bookingId.substring(0, 8).toUpperCase()}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1a1a1a),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: Color(0xfff1f3f5), height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Payable Amount',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1a1a1a),
                ),
              ),
              Text(
                '${amount.toStringAsFixed(2)} EGP',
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

class ConfirmPaymentButton extends StatelessWidget {
  final String bookingId;

  const ConfirmPaymentButton({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: BlocBuilder<CreatePaymentCubit, CreatePaymentState>(
        builder: (context, state) {
          if (state is CreatePaymentLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xff228be6)),
              ),
            );
          }

          return SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                CreatePaymentCubit.get(
                  context,
                ).createPayment(bookingId: bookingId);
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
                'Confirm & Pay Now',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}
