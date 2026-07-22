import 'package:flutter/material.dart';

class ControlBar extends StatelessWidget {
  final VoidCallback onPlay;
  final VoidCallback onPause;
  final VoidCallback onRecord;
  final VoidCallback onSnapshot;
  final VoidCallback onFavorite;
  final VoidCallback onVolume;
  final VoidCallback onQuality;
  final VoidCallback onFullscreen;

  const ControlBar({
    super.key,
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
    return SafeArea(
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.55),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            IconButton(
              tooltip: "Play",
              onPressed: onPlay,
              icon: const Icon(
                Icons.play_arrow,
                color: Colors.white,
              ),
            ),

            IconButton(
              tooltip: "Pause",
              onPressed: onPause,
              icon: const Icon(
                Icons.pause,
                color: Colors.white,
              ),
            ),

            IconButton(
              tooltip: "REC",
              onPressed: onRecord,
              icon: const Icon(
                Icons.fiber_manual_record,
                color: Colors.red,
              ),
            ),

            IconButton(
              tooltip: "Snapshot",
              onPressed: onSnapshot,
              icon: const Icon(
                Icons.photo_camera,
                color: Colors.white,
              ),
            ),

            IconButton(
              tooltip: "Favorito",
              onPressed: onFavorite,
              icon: const Icon(
                Icons.star_border,
                color: Colors.white,
              ),
            ),

            IconButton(
              tooltip: "Volume",
              onPressed: onVolume,
              icon: const Icon(
                Icons.volume_up,
                color: Colors.white,
              ),
            ),

            IconButton(
              tooltip: "Qualidade",
              onPressed: onQuality,
              icon: const Icon(
                Icons.high_quality,
                color: Colors.white,
              ),
            ),

            IconButton(
              tooltip: "Ecrã inteiro",
              onPressed: onFullscreen,
              icon: const Icon(
                Icons.fullscreen,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}