import 'dart:ui';
import 'package:flutter/cupertino.dart';

class AppleGlassCard extends StatelessWidget {
  final Widget child;
  const AppleGlassCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: CupertinoColors.systemBackground.withOpacity(0.7),
            border: Border.all(
              color: CupertinoColors.systemGrey.withOpacity(0.2),
              width: 0.5,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}