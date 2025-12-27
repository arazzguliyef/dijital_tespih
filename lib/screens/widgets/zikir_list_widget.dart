import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class ZikirListWidget extends StatelessWidget {
  final List<Map<String, dynamic>> zikirList;
  final int currentStage;

  const ZikirListWidget({
    super.key,
    required this.zikirList,
    required this.currentStage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.4,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.transparent, AppColors.black.withOpacity(0.9)],
        ),
      ),
      child: ListView.builder(
        padding: const EdgeInsets.only(bottom: 40),
        physics: const BouncingScrollPhysics(),
        itemCount: zikirList.length,
        itemBuilder: (context, index) {
          return _buildZikirItem(index);
        },
      ),
    );
  }

  Widget _buildZikirItem(int index) {
    final bool isActive = index == currentStage;
    final Map<String, dynamic> data = zikirList[index];

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      transform: isActive ? Matrix4.identity().scaled(1.05) : Matrix4.identity(),
      child: Center(
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 400),
          opacity: isActive ? 1.0 : 0.4,
          child: Text(
            data['text'],
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isActive ? 28 : 22,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              color: isActive ? data['color'] : AppColors.white70,
              shadows: isActive
                  ? [
                      Shadow(
                        color: (data['color'] as Color).withOpacity(0.6),
                        blurRadius: 15,
                      )
                    ]
                  : [],
            ),
          ),
        ),
      ),
    );
  }
}
