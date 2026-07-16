import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';

class ProgressRing extends StatelessWidget {
  final double progress;
  final String label;
  final String value;
  
  const ProgressRing({
    super.key,
    required this.progress,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 170,
      height: 170,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 170,
            height: 170,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 10,
              backgroundColor: Colors.white,
              color: AppColors.primary,
            ),
          ),

          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text(label),
            ],
          ),
        ],
      ),
    );
  }
}