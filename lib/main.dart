import 'package:flutter/material.dart';
import 'screens/coupons_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SpacezApp());
}

class SpacezApp extends StatelessWidget {
  const SpacezApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spacez Coupons',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      home: const CouponsPage(),
    );
  }
}
