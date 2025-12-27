import 'package:flutter/material.dart';

class ZikirCounterWidget extends StatelessWidget {
  final int counter;
  final int targetCount;
  final Color activeColor;
  final AnimationController pulseController;

  const ZikirCounterWidget({
    super.key,
    required this.counter,
    required this.targetCount,
    required this.activeColor,
    required this.pulseController,
  });

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: pulseController,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$counter',
            style: TextStyle(
              fontSize: 120,
              fontWeight: FontWeight.w200,
              color: Colors.white,
              height: 1,
              shadows: [
                Shadow(
                  color: activeColor.withOpacity(0.3),
                  blurRadius: 20,
                )
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '/ $targetCount',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white.withOpacity(0.6),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
