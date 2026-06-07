import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';

class Brand extends StatelessWidget {
  const Brand({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          AppStrings.brandLine1,
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.w800,
            height: 1.0,
          ),
        ),
        SizedBox(height: 2),
        Text(
          AppStrings.brandLine2,
          style: TextStyle(
            color: Colors.white,
            fontSize: 46,
            fontWeight: FontWeight.w800,
            letterSpacing: 7,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}
