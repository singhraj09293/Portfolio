import 'package:flutter/material.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_text_style.dart';
import 'package:portfolio/features/home/about_section.dart';
import 'package:portfolio/features/home/feature_project.dart';
import 'package:portfolio/features/home/lets_talk.dart';
import 'package:portfolio/features/home/tool_kit.dart';
import 'package:portfolio/widgets/app_pill.dart';
import 'package:portfolio/widgets/stiker.dart';

class HeroScreen extends StatefulWidget {
  final ValueNotifier<bool> showPills;
  const HeroScreen({super.key, required this.showPills});

  @override
  State<HeroScreen> createState() => _HeroScreenState();
}

class _HeroScreenState extends State<HeroScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final heroHeight = MediaQuery.of(context).size.height;
      widget.showPills.value = _scrollController.offset > heroHeight - 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          controller: _scrollController,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Column(
              children: [
                HeroSection(),
               
                AboutSection(),
                FeatureProject(),
                ToolKit(),
                LetsTalk(),
                SizedBox(height: 70),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: Stack(
        children: [
          Container(color: AppColors.blue),
          Positioned(
            bottom: 140,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                height: 350,
                width: 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.lime,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset('assets/images/boy.png'),
          ),
          Positioned(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 17.0,
                horizontal: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppPill(text: 'DEVCARD FM', borderColor: AppColors.ink),

                  Stiker(text: 'OPEN TO INTERN 2027', angle: 2),
                ],
              ),
            ),
          ),
          Positioned(
            top: 60,
            left: 10,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'RAJ',
                    style: AppTextStyle.display.copyWith(
                      color: AppColors.cream,
                    ),
                  ),
                  Text(
                    'SINGH',
                    style: AppTextStyle.display.copyWith(
                      color: AppColors.cream,
                    ),
                  ),
                  Text(
                    'Flutter Developer · Bhiwandi, Thane.',
                    style: AppTextStyle.body.copyWith(color: AppColors.cream),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 100,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                fixedSize: Size(MediaQuery.of(context).size.width, 55),
              ),
              onPressed: () {},
              icon: const Icon(Icons.play_arrow, color: AppColors.lime),
              label: const Text('Play my 60-second pitch'),
            ),
          ),
        ],
      ),
    );
  }
}
