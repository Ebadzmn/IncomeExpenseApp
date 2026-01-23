import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/network/network_caller.dart';
import '../../../core/network/network_response.dart';
import '../../../core/network/urls.dart';

class SignUpController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isPasswordVisible = false.obs;
  var isAgreed = false.obs;
  var isLoading = false.obs;

  var passwordStrength = 0.0.obs; // 0.0 to 1.0
  var strengthText = "Weak".obs;
  var strengthColor = Colors.red.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleAgreement(bool? value) {
    isAgreed.value = value ?? false;
  }

  void updatePasswordStrength(String password) {
    if (password.isEmpty) {
      passwordStrength.value = 0.0;
      strengthText.value = "Weak";
      strengthColor.value = Colors.red;
      return;
    }

    double strength = 0;
    if (password.length > 5) strength += 0.3;
    if (password.length > 8) strength += 0.3;
    if (password.contains(RegExp(r'[A-Z]'))) strength += 0.2;
    if (password.contains(RegExp(r'[0-9]'))) strength += 0.2;

    passwordStrength.value = strength;

    if (strength < 0.4) {
      strengthText.value = "Weak";
      strengthColor.value = Colors.red;
    } else if (strength < 0.8) {
      strengthText.value = "Fair";
      strengthColor.value = Colors.orange;
    } else {
      strengthText.value = "Strong";
      strengthColor.value = Colors.green;
    }
  }

  Future<void> signUp(BuildContext context) async {
    if (!isAgreed.value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to the Terms of Service')),
      );
      return;
    }

    isLoading.value = true;

    final requestBody = {
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "password": passwordController.text,
    };

    final NetworkResponse response = await NetworkCaller.postRequest(
      url: Urls.signup,
      body: requestBody,
    );

    isLoading.value = false;

    if (response.isSuccess) {
      if (context.mounted) {
        context.pop(); // Go back to login
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account created successfully! Please login.'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.errorMessage ?? 'Sign up failed'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
