import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';

import 'core/theme/app_theme.dart';
import 'features/home/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o MediaKit
  MediaKit.ensureInitialized();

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