import 'package:flutter/material.dart';

import 'screens/profile/profile_screen.dart';
import 'theme/wirabumi_tokens.dart';

void main() {
  runApp(const WirabumiApp());
}

class WirabumiApp extends StatelessWidget {
  const WirabumiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WIRABUMI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: WbColors.bgDefault,
        colorScheme: ColorScheme.fromSeed(
          seedColor: WbColors.actionPrimary,
          primary: WbColors.actionPrimary,
          surface: WbColors.surfaceDefault,
        ),
        textTheme: TextTheme(bodyMedium: WbText.body),
      ),
      home: const ProfileScreen(),
    );
  }
}
