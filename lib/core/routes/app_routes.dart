import 'package:go_router/go_router.dart';
import '../../feature/auth/page/login_page.dart';
import '../../feature/auth/page/signup_page.dart';
import '../../feature/dashboard/page/dashboard_page.dart';
import '../../feature/splash/page/splash_screen.dart';
import '../../feature/transaction/page/add_transaction_page.dart';
import '../../feature/transaction/page/all_transactions_page.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String dashboard = '/dashboard';
  static const String addTransaction = '/add-transaction';
  static const String allTransactions = '/all-transactions';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (context, state) => const SplashScreen()),
      GoRoute(path: login, builder: (context, state) => const LoginPage()),
      GoRoute(path: signup, builder: (context, state) => const SignUpPage()),
      GoRoute(
        path: dashboard,
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: addTransaction,
        builder: (context, state) => const AddTransactionPage(),
      ),
      GoRoute(
        path: allTransactions,
        builder: (context, state) => const AllTransactionsPage(),
      ),
    ],
  );
}
