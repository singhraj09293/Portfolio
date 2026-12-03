import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_text_style.dart';
import 'package:portfolio/widgets/app_pill.dart';

class ProjectRows extends StatelessWidget {
  final String title;
  final String desc;
  final Color badgeColor;
  final Color textColor;
  final int index;
  const ProjectRows({
    super.key,
    required this.title,
    required this.desc,
    required this.badgeColor,
    required this.textColor,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom:8),
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.ink, width: 2),
      ),
      child: Expanded(
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.ink, width: 1.5),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(Icons.music_note, size: 40),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "$index.",
                        style: AppTextStyle.label.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 3),
                      Text(
                        title,
                        style: AppTextStyle.label.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(width: 5),
                      AppPill(
                        text: 'v1.0.0',
                        backgroundColor: badgeColor,
                        textColor: textColor,
                        borderColor: AppColors.ink,
                      ),
                    ],
                  ),
                  Text(desc),
                ],
              ),
            ),
            SizedBox(width: 5),
            CircleAvatar(
              backgroundColor: AppColors.ink,
              radius: 25,
              child: Icon(Icons.play_arrow, color: AppColors.cream),
            ),
          ],
        ),
      ),
    );
  }
}
