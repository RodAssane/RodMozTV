import 'package:flutter/material.dart';

import 'top_bar.dart';
import 'control_bar.dart';

class PlayerOverlay extends StatelessWidget {
  final String title;
  final bool visible;

  final VoidCallback onBack;
  final VoidCallback onPlay;
  final VoidCallback onPause;
  final VoidCallback onRecord;
  final VoidCallback onSnapshot;
  final VoidCallback onFavorite;
  final VoidCallback onVolume;
  final VoidCallback onQuality;
  final VoidCallback onFullscreen;

  const PlayerOverlay({
    super.key,
    required this.title,
    required this.visible,
    required this.onBack,
    required this.onPlay,
    required this.onPause,
    required this.onRecord,
    required this.onSnapshot,
    required this.onFavorite,
    required this.onVolume,
    required this.onQuality,
    required this.onFullscreen,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: visible ? 1 : 0,
      child: IgnorePointer(
        ignoring: !visible,
        child: Column(
          children: [
            TopBar(
              title: title,
              onBack: onBack,
            ),

            const Spacer(),

            ControlBar(
              onPlay: onPlay,
              onPause: onPause,
              onRecord: onRecord,
              onSnapshot: onSnapshot,
              onFavorite: onFavorite,
              onVolume: onVolume,
              onQuality: onQuality,
              onFullscreen: onFullscreen,
            ),
          ],
        ),
      ),
    );
  }
}