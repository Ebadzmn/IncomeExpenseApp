import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/values/app_colors.dart';
import '../controller/dashboard_controller.dart';
import '../widget/balance_card.dart';
import '../widget/home_header.dart';
import '../widget/income_expense_card.dart';
import '../widget/monthly_expenses_chart.dart';
import '../widget/recent_transactions_list.dart';

class DashboardHomeView extends StatelessWidget {
  const DashboardHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeHeader(),
            const SizedBox(height: 24),
            const BalanceCard(),
            const SizedBox(height: 24),
            Obx(
              () => Row(
                children: [
                  Expanded(
                    child: IncomeExpenseCard(
                      label: 'Income',
                      amount:
                          '+\$${controller.totalIncome.value.toStringAsFixed(2)}',
                      icon: Icons.arrow_downward,
                      iconColor: AppColors.primaryGreen,
                      arrowBgColor: AppColors.primaryGreen,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: IncomeExpenseCard(
                      label: 'Expense',
                      amount:
                          '-\$${controller.totalExpense.value.toStringAsFixed(2)}',
                      icon: Icons.arrow_upward,
                      iconColor: Colors.redAccent,
                      arrowBgColor: Colors.redAccent,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const MonthlyExpensesChart(),
            const SizedBox(height: 24),
            const RecentTransactionsList(),
            const SizedBox(height: 100), // Space for bottom bar
          ],
        ),
      ),
    );
  }
}
