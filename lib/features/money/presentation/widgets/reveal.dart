import 'package:flutter/material.dart';

class Reveal extends StatelessWidget {
  const Reveal({super.key, required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, c) => Opacity(
        opacity: animation.value.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, (1 - animation.value) * 30),
          child: c,
        ),
      ),
      child: child,
    );
  }
}
