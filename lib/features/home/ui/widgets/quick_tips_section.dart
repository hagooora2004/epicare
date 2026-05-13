import 'package:flutter/material.dart';
import 'package:epic_care/core/constants/app_colors.dart';
import 'tip_card.dart';

class QuickTipsSection extends StatelessWidget {
  final List<TipData> tips;

  const QuickTipsSection({
    super.key,
    required this.tips,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Tips',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ...tips.map((tip) => TipCard(tip: tip)),
        ],
      ),
    );
  }
}
