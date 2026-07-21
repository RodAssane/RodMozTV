import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_page.dart';

void main() {
  runApp(const RodMozTV());
}

class RodMozTV extends StatelessWidget {
  const RodMozTV({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RodMozTV',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomePage(),
    );
  }
}