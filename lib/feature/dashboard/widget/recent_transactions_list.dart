import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:income_expense_my/core/routes/app_routes.dart';
import '../../../core/values/app_colors.dart';
import '../controller/dashboard_controller.dart';

class RecentTransactionsList extends StatelessWidget {
  const RecentTransactionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Transactions',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.push(AppRoutes.allTransactions);
              },
              child: const Row(
                children: [
                  Text(
                    'See All',
                    style: TextStyle(
                      color: AppColors.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward,
                    color: AppColors.primaryGreen,
                    size: 16,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Obx(() {
          final controller = Get.find<DashboardController>();
          if (controller.transactionList.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  'No transactions yet',
                  style: TextStyle(color: Colors.white54),
                ),
              ),
            );
          }

          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.transactionList.length > 5
                ? 5
                : controller.transactionList.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final transaction = controller.transactionList[index];
              final isExpense = transaction['type'] == 'expense';
              final amount = (transaction['price'] ?? 0).toDouble();
              final dateStr = transaction['date'];
              final categoryName = transaction['categoryName'] ?? 'Unknown';
              final DateTime date =
                  DateTime.tryParse(dateStr) ?? DateTime.now();
              final formattedDate = "${date.day}/${date.month}/${date.year}";

              return _buildTransactionItem(
                icon: isExpense
                    ? Icons.shopping_bag_outlined
                    : Icons.attach_money, // Simple logic
                color: isExpense ? Colors.orangeAccent : AppColors.primaryGreen,
                title: transaction['name'] ?? categoryName,
                subtitle: '$categoryName • $formattedDate',
                amount:
                    '${isExpense ? "-" : "+"}\$${amount.toStringAsFixed(2)}',
              );
            },
          );
        }),
      ],
    );
  }

  Widget _buildTransactionItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required String amount,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A3C30),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
