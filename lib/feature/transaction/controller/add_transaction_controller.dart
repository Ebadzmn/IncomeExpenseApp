import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/network_caller.dart';
import '../../../core/network/urls.dart';

class AddTransactionController extends GetxController {
  var amountController = TextEditingController(text: '0.00');
  var selectedType = 'Expense'.obs; // Expense or Income
  var selectedCategory = 'Food'.obs;
  var selectedWallet = 'Main Wallet'.obs;
  var selectedDate = DateTime.now().obs;
  var noteController = TextEditingController();

  final RxList<Map<String, dynamic>> categories = <Map<String, dynamic>>[
    // Initial default categories (will be replaced or appended by API)
    {'name': 'Add', 'icon': Icons.add},
  ].obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    final response = await NetworkCaller.getRequest(url: Urls.categories);
    if (response.isSuccess) {
      final List<dynamic> data = response.body?['data'] ?? [];

      // Create new list from API data
      final List<Map<String, dynamic>> newCategories = data
          .map((item) {
            return {
              'name': item['name'],
              'id': item['id'],
              'icon':
                  Icons.category, // Default icon since API doesn't provide it
            };
          })
          .toList()
          .cast<Map<String, dynamic>>();

      // Add 'Add' button at the end
      newCategories.add({'name': 'Add', 'icon': Icons.add});

      // Update observable list
      categories.assignAll(newCategories);

      // Select first category if available and not 'Add'
      if (newCategories.isNotEmpty && newCategories.first['name'] != 'Add') {
        selectedCategory.value = newCategories.first['name'];
      }
    }
  }

  void setType(String type) {
    selectedType.value = type;
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  Future<void> addCategory(String name, BuildContext context) async {
    final response = await NetworkCaller.postRequest(
      url: Urls.categories,
      body: {'name': name},
    );

    if (response.isSuccess) {
      final String? id = response.body?['data']?['id'];
      // Insert before the last item (which is 'Add')
      categories.insert(categories.length - 1, {
        'name': name,
        'id': id,
        'icon': Icons.category, // Default icon for new categories
      });
      selectedCategory.value = name; // Auto-select new category
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Category added successfully')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response.errorMessage ?? 'Failed to add category'),
        ),
      );
    }
  }

  Future<void> saveTransaction(BuildContext context) async {
    final String amount = amountController.text;
    final String type = selectedType.value.toLowerCase();
    final String categoryName = selectedCategory.value;
    final String note = noteController.text;
    final DateTime date = selectedDate.value;

    if (amount.isEmpty || double.tryParse(amount) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    // Find category ID
    final category = categories.firstWhere(
      (c) => c['name'] == categoryName,
      orElse: () => {},
    );
    final String? categoryId = category['id'];

    if (categoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a valid category')),
      );
      return;
    }

    final Map<String, dynamic> body = {
      "name": note.isEmpty
          ? categoryName
          : note, // Use note as name, fallback to category
      "categoryId": categoryId,
      "type": type,
      "price": double.parse(amount),
      "date":
          "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
    };

    final response = await NetworkCaller.postRequest(
      url: Urls.transactions,
      body: body,
    );

    if (response.isSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaction saved successfully')),
      );
      // Navigate back to Dashboard and refresh?
      // For now just close page
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response.errorMessage ?? 'Failed to save transaction'),
        ),
      );
    }
  }

  void reset() {
    amountController.text = '0.00';
    selectedType.value = 'Expense';
    if (categories.isNotEmpty && categories.first['name'] != 'Add') {
      selectedCategory.value = categories.first['name'];
    }
    selectedWallet.value = 'Main Wallet';
    selectedDate.value = DateTime.now();
    noteController.clear();
  }

  @override
  void onClose() {
    amountController.dispose();
    noteController.dispose();
    super.onClose();
  }
}
