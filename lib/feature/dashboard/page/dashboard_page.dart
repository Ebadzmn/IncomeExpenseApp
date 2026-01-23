import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:income_expense_my/core/routes/app_routes.dart';
import '../../../core/values/app_colors.dart';
import '../controller/dashboard_controller.dart';
import '../widget/custom_bottom_nav_bar.dart';

import '../../budget/page/budget_page.dart';
import '../widget/dashboard_home_view.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Obx(() {
        if (controller.selectedIndex.value == 2) {
          return const BudgetPage();
        }
        return const DashboardHomeView();
      }),
      floatingActionButton: controller.selectedIndex.value == 2
          ? null
          : Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryGreen.withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: FloatingActionButton(
                onPressed: () {
                  context.push(AppRoutes.addTransaction);
                },
                backgroundColor: AppColors.primaryGreen,
                shape: const CircleBorder(),
                elevation: 0,
                child: const Icon(Icons.add, color: Colors.black, size: 32),
              ),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Obx(
        () => CustomBottomNavBar(
          selectedIndex: controller.selectedIndex.value,
          onTap: (index) {
            controller.changeTabIndex(index);
          },
        ),
      ),
    );
  }
}
