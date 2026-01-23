import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:income_expense_my/core/values/app_colors.dart';
import 'package:income_expense_my/feature/dashboard/controller/dashboard_controller.dart';

class AllTransactionsPage extends StatelessWidget {
  const AllTransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find<DashboardController>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        title: const Text(
          'All Transactions',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Obx(() {
        if (controller.transactionList.isEmpty) {
          return const Center(
            child: Text(
              'No transactions yet',
              style: TextStyle(color: Colors.white54),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.transactionList.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final transaction = controller.transactionList[index];
            final isExpense = transaction['type'] == 'expense';
            final amount = (transaction['price'] ?? 0).toDouble();
            final dateStr = transaction['date'];
            final categoryName = transaction['categoryName'] ?? 'Unknown';
            final DateTime date = DateTime.tryParse(dateStr) ?? DateTime.now();
            final formattedDate = "${date.day}/${date.month}/${date.year}";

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
                      color:
                          (isExpense
                                  ? Colors.orangeAccent
                                  : AppColors.primaryGreen)
                              .withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isExpense
                          ? Icons.shopping_bag_outlined
                          : Icons.attach_money,
                      color: isExpense
                          ? Colors.orangeAccent
                          : AppColors.primaryGreen,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transaction['name'] ?? categoryName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '$categoryName • $formattedDate',
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${isExpense ? "-" : "+"}\$${amount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
