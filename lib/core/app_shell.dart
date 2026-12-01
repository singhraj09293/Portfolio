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
  final ValueNotifier<bool> showPill = ValueNotifier(false);
  final screens = ['Now Playing', 'TrackList'];
  @override
  void dispose() {
    _controller.dispose();
    showPill.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (i) => setState(() {
              currentIndex = i;
            }),
            children: [
              HeroScreen(showPills: showPill),
              WorkScreen(),
            ],
          ),
          Positioned(
            bottom: 16,
            left: 24,
            right: 24,
            child: ValueListenableBuilder<bool>(
              valueListenable: showPill,
              builder: (BuildContext context, visible, child) {
                return AnimatedOpacity(
                  opacity: visible || currentIndex != 0 ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: child,
                );
              },
              child: MiniPlayer(
                title: screens[currentIndex],
                onPrevious: () {
                  _controller.previousPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                  );
                },
                onNext: () {
                 
                  _controller.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
