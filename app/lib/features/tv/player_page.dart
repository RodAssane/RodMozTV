import 'dart:async';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../core/models/channel.dart';

class PlayerPage extends StatefulWidget {
  final Channel channel;

  const PlayerPage({
    super.key,
    required this.channel,
  });

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  late final VideoPlayerController _videoController;
  ChewieController? _chewieController;

  bool _showOverlay = true;
  Timer? _overlayTimer;

  @override
  void initState() {
    super.initState();

    _videoController = VideoPlayerController.networkUrl(
      Uri.parse(widget.channel.url),
    );

    _initializePlayer();
    _startOverlayTimer();
  }

  Future<void> _initializePlayer() async {
    await _videoController.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoController,
      autoPlay: true,
      looping: false,
      allowFullScreen: true,
      allowMuting: true,
      showControls: false,
    );

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _play() async {
    await _videoController.play();
  }

  void _startOverlayTimer() {
    _overlayTimer?.cancel();

    _overlayTimer = Timer(
      const Duration(seconds: 3),
      () {
        if (!mounted) return;

        setState(() {
          _showOverlay = false;
        });
      },
    );
  }

  void _showControls() {
    if (!_showOverlay) {
      setState(() {
        _showOverlay = true;
      });
    }

    _startOverlayTimer();
  }

  @override
  void dispose() {
    _overlayTimer?.cancel();
    _chewieController?.dispose();
    _videoController.dispose();
    super.dispose();
  }

  Widget _buildOverlay() {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: _showOverlay ? 1 : 0,
      child: IgnorePointer(
        ignoring: !_showOverlay,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.65),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  color: Colors.white,
                  tooltip: "Voltar",
                ),

                const Spacer(),

                // PLAY
                IconButton(
                  onPressed: _play,
                  icon: const Icon(Icons.play_arrow),
                  color: Colors.white,
                  tooltip: "Play",
                ),

                // PAUSE (será ligado no próximo passo)
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.pause),
                  color: Colors.white,
                  tooltip: "Pause",
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.fiber_manual_record,
                    color: Colors.red,
                  ),
                  tooltip: "REC",
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.photo_camera),
                  color: Colors.white,
                  tooltip: "Snapshot",
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.star_border),
                  color: Colors.white,
                  tooltip: "Favorito",
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.volume_up),
                  color: Colors.white,
                  tooltip: "Volume",
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.high_quality),
                  color: Colors.white,
                  tooltip: "Qualidade",
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.fullscreen),
                  color: Colors.white,
                  tooltip: "Ecrã inteiro",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_chewieController == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: MouseRegion(
        onHover: (_) => _showControls(),
        onEnter: (_) => _showControls(),
        child: GestureDetector(
          onTap: _showControls,
          child: Stack(
            children: [
              Positioned.fill(
                child: Chewie(
                  controller: _chewieController!,
                ),
              ),
              Positioned.fill(
                child: _buildOverlay(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}