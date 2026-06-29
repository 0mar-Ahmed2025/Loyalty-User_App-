import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/core/shared_widgets/animated_entrance.dart';
import 'package:intl/intl.dart';
import 'package:user_app/features/user/transactions/cubits/points/get_points_cubit.dart';
import 'package:user_app/features/user/transactions/cubits/points/get_points_state.dart';
import 'package:user_app/features/user/transactions/data/models/points_response_model.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetPointsCubit()..getPointsTransactions(),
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
            'Transaction History',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xff1a1a1a),
              letterSpacing: 0.5,
            ),
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<GetPointsCubit, GetPointsState>(
          builder: (context, state) {
            if (state is GetPointsLoading) {
              return const PointsLoadingIndicator();
            } else if (state is GetPointsError) {
              return PointsErrorView(errorMessage: state.error);
            } else if (state is GetPointsSuccess) {
              if (state.transactions.isEmpty) {
                return const EmptyPointsState();
              }
              return Column(
                children: [
                  AnimatedEntrance(
                    index: 0,
                    child: PointsSummaryCard(transactions: state.transactions),
                  ),
                  Expanded(
                    child: TransactionListView(
                      transactions: state.transactions,
                    ),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class PointsSummaryCard extends StatelessWidget {
  final List<PointHistoryModel> transactions;

  const PointsSummaryCard({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    num totalEarned = 0;
    num totalLost = 0;

    for (var item in transactions) {
      totalEarned += item.earngPoints ?? 0;
      totalLost += item.lostPoints ?? 0;
    }

    final num netBalance = totalEarned - totalLost;

    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xff1a1a1a), Color(0xff2d3748)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff070d18).withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TOTAL POINTS BALANCE',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xffadb5bd),
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$netBalance Pts',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.stars_rounded,
              color: Color(0xfffab005),
              size: 36,
            ),
          ),
        ],
      ),
    );
  }
}

class TransactionListView extends StatelessWidget {
  final List<PointHistoryModel> transactions;

  const TransactionListView({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        return AnimatedEntrance(
          index: index + 1,
          child: TransactionItemCard(transaction: transactions[index]),
        );
      },
    );
  }
}

class TransactionItemCard extends StatelessWidget {
  final PointHistoryModel transaction;

  const TransactionItemCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final bool isEarned = (transaction.earngPoints ?? 0) > 0;
    final num pointsValue = isEarned
        ? (transaction.earngPoints ?? 0)
        : (transaction.lostPoints ?? 0);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff070d18).withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isEarned
                  ? const Color(0xffe6fcf5)
                  : const Color(0xfffff5f5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              isEarned ? Icons.add_card_rounded : Icons.money_off_rounded,
              color: isEarned
                  ? const Color(0xff0ca678)
                  : const Color(0xfffa5252),
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.due ?? 'Points Operation',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff212529),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  transaction.createdAt != null
                      ? DateFormat(
                          'dd MMM yyyy, hh:mm a',
                        ).format(transaction.createdAt!)
                      : 'N/A',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xffadb5bd),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Text(
            isEarned ? '+$pointsValue' : '-$pointsValue',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: isEarned
                  ? const Color(0xff0ca678)
                  : const Color(0xfffa5252),
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyPointsState extends StatelessWidget {
  const EmptyPointsState({super.key});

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
              Icons.history_toggle_off_rounded,
              size: 40,
              color: Color(0xff868e96),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'No Transactions Yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xff212529),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Your points history will be listed here.',
            style: TextStyle(fontSize: 14, color: Color(0xff868e96)),
          ),
        ],
      ),
    );
  }
}

class PointsLoadingIndicator extends StatelessWidget {
  const PointsLoadingIndicator({super.key});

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

class PointsErrorView extends StatelessWidget {
  final String errorMessage;

  const PointsErrorView({super.key, required this.errorMessage});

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
