import 'package:flutter/material.dart';
import 'package:portfolio/features/home/hero_screen.dart';
import 'package:portfolio/features/work/work_screen.dart';
import 'package:portfolio/widgets/mini_player.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int currentIndex = 0;
  final PageController _controller = PageController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            children: [HeroScreen(), WorkScreen()],
          ),
          Positioned(
            bottom: 16,
            left: 24,
            right: 24,
            child: MiniPlayer(
              title: 'Now Playing',
              onPrevious: () {},
              onNext: () {},
            ),
          ),
        ],
      ),
    );
  }
}
