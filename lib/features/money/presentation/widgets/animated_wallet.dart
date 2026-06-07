import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class AnimatedWallet extends StatelessWidget {
  const AnimatedWallet({super.key, this.size = 132});

  final double size;

  @override
  Widget build(BuildContext context) {
    final w = size;
    final h = size * 0.82;

    final transform = Matrix4.identity()
      ..setEntry(3, 2, 0.0012)
      ..rotateX(-0.18)
      ..rotateY(0.22)
      ..rotateZ(-0.12);

    return Transform(
      alignment: Alignment.center,
      transform: transform,
      child: SizedBox(
        width: w,
        height: h + h * 0.22,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 0,
              child: Container(
                width: w * 0.82,
                height: h * 0.55,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.flapA, AppColors.flapB],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                width: w,
                height: h,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.goldA, AppColors.goldB],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.45),
                      blurRadius: 26,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  '₹',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: h * 0.46,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
