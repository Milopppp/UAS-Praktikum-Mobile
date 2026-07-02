import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'services/api_service.dart';
import 'providers/event_provider.dart';
import 'providers/order_provider.dart';
import 'bindings/auth_binding.dart';
import 'controllers/auth_controller.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/event_detail_page.dart';
import 'pages/checkout_page.dart';
import 'pages/orders_page.dart';
import 'pages/order_detail_page.dart';
import 'pages/tickets_page.dart';
import 'pages/ticket_detail_page.dart';
import 'pages/profile_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => EventProvider(apiService),
        ),
        ChangeNotifierProvider(
          create: (_) => OrderProvider(apiService),
        ),
      ],
      child: GetMaterialApp(
        title: 'Movie Ticketing',
        debugShowCheckedModeBanner: false,
        initialBinding: AuthBinding(),
        theme: ThemeData(
          colorSchemeSeed: Colors.deepPurple,
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.grey[50],
        ),
        initialRoute: '/splash',
        getPages: [
          GetPage(name: '/splash', page: () => const SplashPage()),
          GetPage(name: '/login', page: () => const LoginPage()),
          GetPage(name: '/register', page: () => const RegisterPage()),
          GetPage(name: '/home', page: () => const HomePage()),
          GetPage(name: '/event-detail', page: () {
            final id = Get.arguments as int;
            return EventDetailPage(eventId: id);
          }),
          GetPage(name: '/checkout', page: () {
            final args = Get.arguments as Map<String, dynamic>;
            return CheckoutPage(args: args);
          }),
          GetPage(name: '/orders', page: () => const OrdersPage()),
          GetPage(name: '/order-detail', page: () {
            final id = Get.arguments as int;
            return OrderDetailPage(orderId: id);
          }),
          GetPage(name: '/tickets', page: () => const TicketsPage()),
          GetPage(name: '/ticket-detail', page: () {
            final id = Get.arguments as int;
            return TicketDetailPage(ticketId: id);
          }),
          GetPage(name: '/profile', page: () => const ProfilePage()),
        ],
      ),
    );
  }
}

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final auth = Get.find<AuthController>();
    final loggedIn = await auth.tryAutoLogin();
    if (loggedIn) {
      Get.offAllNamed('/home');
    } else {
      Get.offAllNamed('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
