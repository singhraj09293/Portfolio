import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_text_style.dart';
import 'package:portfolio/widgets/app_pill.dart';

class ProjectRows extends StatelessWidget {
  final String title;
  final String desc;
  final Color badgeColor;
  final Color textColor;
  const ProjectRows({
    super.key,
    required this.title,
    required this.desc,
    required this.badgeColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.ink, width: 1),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.ink, width: 1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(Icons.music_note),
          ),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Text(title, style: AppTextStyle.label),
                    AppPill(
                      text: 'v1.0.0',
                      backgroundColor: badgeColor,
                      textColor: textColor,
                    ),
                  ],
                ),
                Text(desc, style: AppTextStyle.label),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
