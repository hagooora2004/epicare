import 'package:flutter/material.dart';
import 'package:epic_care/core/constants/app_colors.dart';

class TipData {
  final String title;
  final String description;
  final String sourceName;
  final String? sourceUrl;
  final String imagePath;

  const TipData({
    required this.title,
    required this.description,
    required this.sourceName,
    this.sourceUrl,
    required this.imagePath,
  });
}

class TipCard extends StatelessWidget {
  final TipData tip;
  final VoidCallback? onSourceTap;

  const TipCard({
    super.key,
    required this.tip,
    this.onSourceTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tip image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              tip.imagePath,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.primaryP100.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.image_outlined,
                    color: AppColors.primary,
                    size: 28,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),

          // Tip content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  tip.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),

                // Description
                Text(
                  tip.description,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),

                // Source
                Row(
                  children: [
                    Text(
                      'Source: ',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    GestureDetector(
                      onTap: onSourceTap,
                      child: Text(
                        tip.sourceName,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // External link icon
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(
              Icons.open_in_new,
              size: 16,
              color: AppColors.textHint,
            ),
          ),
        ],
      ),
    );
  }
}
