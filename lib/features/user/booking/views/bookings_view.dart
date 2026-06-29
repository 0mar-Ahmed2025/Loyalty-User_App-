import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/core/shared_widgets/animated_entrance.dart';
import 'package:user_app/core/shared_widgets/animated_pressable.dart';
import 'package:intl/intl.dart';
import 'package:user_app/features/user/booking/cubits/get_all_bookings/get_bookings_cubit.dart';
import 'package:user_app/features/user/booking/cubits/get_all_bookings/get_bookings_state.dart';
import 'package:user_app/features/user/booking/data/models/booking_model.dart';
import 'package:user_app/features/user/booking/views/book_details_view.dart';

class BookingsView extends StatelessWidget {
  const BookingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetBookingsCubit()..getAllBookings(),
      child: Scaffold(
        backgroundColor: const Color(0xfffdfbf7),
        appBar: AppBar(
          title: const Text(
            'My Bookings',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xff1a1a1a),
              letterSpacing: 0.5,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xfffdfbf7),
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: BlocBuilder<GetBookingsCubit, GetBookingsState>(
          builder: (context, state) {
            if (state is GetBookingsLoading) {
              return BookingLoadingIndicator();
            } else if (state is GetBookingsError) {
              return BookingErrorView(errorMessage: state.error);
            } else if (state is GetBookingsSuccess) {
              if (state.bookings.isEmpty) {
                return const EmptyBookingsState();
              }
              return RefreshIndicator(
                onRefresh: () => GetBookingsCubit.get(context).getAllBookings(),
                child: BookingsListView(bookings: state.bookings),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class BookingsListView extends StatelessWidget {
  final List<BookingModel> bookings;

  const BookingsListView({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        return AnimatedEntrance(
          index: index,
          child: BookingCard(booking: bookings[index]),
        );
      },
    );
  }
}

class BookingCard extends StatelessWidget {
  final BookingModel booking;

  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return AnimatedPressable(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookingDetailsView(booking: booking),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff070d18).withOpacity(0.03),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  BookingImage(imageUrl: booking.product?.image),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            BookingCategoryTag(
                              categoryName: booking.product?.category?.name,
                            ),
                            BookingStatusBadge(status: booking.bookingStatus),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          booking.product?.name ?? 'Package Trip Tour',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff212529),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          booking.product?.company?.name ?? 'Global Transport',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xff868e96),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xfff8f9fa)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BookingInfoColumn(
                    label: 'BOOKING DATE',
                    value: booking.createdAt != null
                        ? DateFormat('dd MMM yyyy').format(booking.createdAt!)
                        : 'N/A',
                  ),
                  BookingInfoColumn(
                    label: 'TOTAL PRICE',
                    value:
                        '${booking.finalPrice ?? booking.totalPrice ?? 0} EGP',
                    isPrice: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookingImage extends StatelessWidget {
  final String? imageUrl;

  const BookingImage({super.key, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: imageUrl != null && imageUrl!.startsWith('http')
          ? Image.network(
              imageUrl!,
              width: 75,
              height: 75,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const DefaultImagePlaceholder(),
            )
          : const DefaultImagePlaceholder(),
    );
  }
}

class DefaultImagePlaceholder extends StatelessWidget {
  const DefaultImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      height: 75,
      color: const Color(0xfff1f3f5),
      child: const Icon(
        Icons.flight_outlined,
        color: Color(0xffadb5bd),
        size: 28,
      ),
    );
  }
}

class BookingCategoryTag extends StatelessWidget {
  final String? categoryName;

  const BookingCategoryTag({super.key, this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xfff1f3f5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        categoryName?.toUpperCase() ?? 'OUTSIDE',
        style: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: Color(0xff495057),
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class BookingStatusBadge extends StatelessWidget {
  final String? status;
  final String? paymentStatus;

  const BookingStatusBadge({super.key, this.status, this.paymentStatus});

  @override
  Widget build(BuildContext context) {
    final normalizedStatus = status?.toLowerCase() ?? 'pending';
    Color backgroundColor;
    Color textColor;

    if (normalizedStatus == 'paid' || normalizedStatus == 'confirmed') {
      backgroundColor = const Color(0xffe6fcf5);
      textColor = const Color(0xff0ca678);
    } else if (normalizedStatus == 'cancelled') {
      backgroundColor = const Color(0xfffff5f5);
      textColor = const Color(0xfffa5252);
    } else {
      backgroundColor = const Color(0xfffff9db);
      textColor = const Color(0xfff59f00);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        normalizedStatus.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: textColor,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class BookingInfoColumn extends StatelessWidget {
  final String label;
  final String value;
  final bool isPrice;

  const BookingInfoColumn({
    super.key,
    required this.label,
    required this.value,
    this.isPrice = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isPrice
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: Color(0xffadb5bd),
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: isPrice ? 16 : 14,
            fontWeight: isPrice ? FontWeight.bold : FontWeight.w600,
            color: isPrice ? const Color(0xff228be6) : const Color(0xff343a40),
          ),
        ),
      ],
    );
  }
}

class EmptyBookingsState extends StatelessWidget {
  const EmptyBookingsState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Color(0xfff1f3f5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.bookmark_border_rounded,
              size: 40,
              color: Color(0xff868e96),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'No Bookings Found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xff212529),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Your booking history will appear here.',
            style: TextStyle(fontSize: 14, color: Color(0xff868e96)),
          ),
        ],
      ),
    );
  }
}

class BookingLoadingIndicator extends StatelessWidget {
  const BookingLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Color(0xff228be6)),
        strokeWidth: 3,
      ),
    );
  }
}

class BookingErrorView extends StatelessWidget {
  final String errorMessage;

  const BookingErrorView({super.key, required this.errorMessage});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Text(
          errorMessage,
          style: const TextStyle(
            color: Color(0xfffa5252),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
