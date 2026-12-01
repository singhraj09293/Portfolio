import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_text_style.dart';
import 'package:portfolio/widgets/app_pill.dart';
import 'package:portfolio/widgets/fact_tile.dart';
import 'package:portfolio/widgets/project_rows.dart';
import 'package:portfolio/widgets/section_block.dart';
import 'package:portfolio/widgets/stiker.dart';

class WorkScreen extends StatefulWidget {
  const WorkScreen({super.key});

  @override
  State<WorkScreen> createState() => _WorkScreenState();
}

class _WorkScreenState extends State<WorkScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SectionBlock(
        color: AppColors.orange,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppPill(
                    text: '02 tracks',
                    backgroundColor: AppColors.ink,
                    textColor: AppColors.cream,
                  ),
                  Stiker(text: 'SIDE A'),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'TrackList',
                style: AppTextStyle.display.copyWith(color: AppColors.ink),
              ),
              SizedBox(height: 10),
              ProjectRows(
                title: 'Scorekar',
                desc: 'Offline cricket scoring for gully matches',
                badgeColor: AppColors.lime,
                textColor: AppColors.ink,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
