import 'package:get/get.dart';
import '../../../core/network/network_caller.dart';
import '../../../core/network/urls.dart';

class DashboardController extends GetxController {
  // Add state variables here as needed
  var isWalletHidden = false.obs;
  var userName = 'User'.obs;

  final RxDouble totalIncome = 0.0.obs;
  final RxDouble totalExpense = 0.0.obs;
  final RxDouble totalBalance = 0.0.obs;
  final RxList<dynamic> transactionList = <dynamic>[].obs;

  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    loadUserData();
    fetchDashboardData();
  }

  Future<void> loadUserData() async {
    final userData = await NetworkCaller.getUserData();
    userName.value = userData['name'] ?? 'User';
  }

  Future<void> fetchDashboardData() async {
    final response = await NetworkCaller.getRequest(url: Urls.transactions);
    if (response.isSuccess) {
      final body = response.body;
      totalIncome.value = (body?['totalIncome'] ?? 0).toDouble();
      totalExpense.value = (body?['totalExpense'] ?? 0).toDouble();
      totalBalance.value = (body?['totalBalance'] ?? 0).toDouble();

      if (body?['data'] != null) {
        transactionList.assignAll(body!['data']);
      }
    }
  }

  void toggleWalletVisibility() {
    isWalletHidden.value = !isWalletHidden.value;
  }
}
