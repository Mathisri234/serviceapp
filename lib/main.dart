import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Firebase core
import 'firebase_options.dart'; // FlutterFire generated options

// App pages
import 'splash_screen.dart';
import 'activity_config.dart';
import 'selection_page.dart';
import 'dual_login_page.dart';
import 'plumbing_page.dart';
import 'home_supply_page.dart';
import 'smart_city_page.dart';
import 'account_page.dart';
import 'e_plumbing_page.dart';
import 'w_plumbing_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Required before Firebase init
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ElectricMaduraiApp());
}

class ElectricMaduraiApp extends StatelessWidget {
  const ElectricMaduraiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Electric Madurai',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(), // 👋 Initial screen
      routes: {
        '/selection': (context) => const SelectionPage(),
        '/login': (context) => DualLoginPage(),
        '/config': (context) => const ActivityConfig(),
        '/homesupply': (context) => const HomeSupplyPage(),
        '/plumbing': (context) => const PlumbingPage(),
        '/smartcity': (context) => const SmartCityPage(),
        '/account': (context) => const AccountPage(),
        '/eplumbing': (context) => const EPlumbingPage(),
        '/wplumbing': (context) => const WPlumbingPage(),
      },
    );
  }
}
