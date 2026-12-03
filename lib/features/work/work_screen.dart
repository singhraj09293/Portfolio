import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_text_style.dart';
import 'package:portfolio/widgets/app_pill.dart';
import 'package:portfolio/widgets/project_rows.dart';
import 'package:portfolio/widgets/section_block.dart';
import 'package:portfolio/widgets/stiker.dart';

class WorkScreen extends StatefulWidget {
  const WorkScreen({super.key});

  @override
  State<WorkScreen> createState() => _WorkScreenState();
}

class _WorkScreenState extends State<WorkScreen> {
  final List<String> projects = [
    'Bahi',
    'ScoreKar',
    'MovieFlex',
    'Newzly',
    'Kauto',
    'codeRush',
    'Weather',
    'To-Do',
  ];
  final List<String> descriptions = [
    'App to digitize challan and worker management for garment manufacturing.',
    'Offline cricket scoring app for gully and box cricket, with undo and a Player of the Match card.',
    'Movie browser showing title, year, rating, genre, director, cast and plot, built with Riverpod.',
    'News app that fetches top headlines from NewsAPI.org.',
    'Shopping app UI with categories, search, cart, wishlist, address, profile and light/dark themes.',
    'CodeRush track your knowledge with codeRush.',
    'WeatherApp track your loction weather and enjoy it.',
    'My first Flutter app, a simple to-do list.',
  ];
  final List<Color> badgeColors = [
    AppColors.blue,
    AppColors.cream,
    AppColors.orange,
    AppColors.ink,
  ];
  Color _textOn(Color background) {
    return background.computeLuminance() > 0.25
        ? AppColors.ink
        : AppColors.cream;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SectionBlock(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          color: AppColors.orange,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 10),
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
                  style: AppTextStyle.display.copyWith(
                    color: AppColors.ink,
                    fontSize: 40,
                  ),
                ),
                SizedBox(height: 30),
                for (int i = 0; i < projects.length; i++)
                  ProjectRows(
                    title: projects[i],
                    desc: descriptions[i],
                    badgeColor: badgeColors[i % badgeColors.length],
                    textColor: _textOn(badgeColors[i % badgeColors.length]),
                    index: i + 1,
                  ),
                  SizedBox(height: 5,),
                  Text('Tap a track to open the album',style:AppTextStyle.label,),
                SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
