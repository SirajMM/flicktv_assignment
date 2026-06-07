import 'package:flutter/material.dart';

import 'core/constants/app_strings.dart';
import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'features/money/presentation/pages/money_page.dart';

class FlickMoneyApp extends StatelessWidget {
  const FlickMoneyApp({super.key});

  static const double _maxTextScaleFactor = 1.15;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appTitle,
      theme: AppTheme.dark,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(
            textScaler: mq.textScaler.clamp(maxScaleFactor: _maxTextScaleFactor),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: MoneyPage(
        getMoneyFeatures: Injection.getMoneyFeatures,
        getConfettiBurst: Injection.getConfettiBurst,
      ),
    );
  }
}
