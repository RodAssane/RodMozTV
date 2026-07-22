import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';

import '../../core/models/channel.dart';

class RadioPlayerPage extends StatefulWidget {
  final Channel channel;

  const RadioPlayerPage({
    super.key,
    required this.channel,
  });

  @override
  State<RadioPlayerPage> createState() => _RadioPlayerPageState();
}

class _RadioPlayerPageState extends State<RadioPlayerPage> {
  late final Player _player;

  bool _playing = false;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _player = Player();
  }

  Future<void> _play() async {
    try {
      setState(() => _loading = true);

      await _player.open(
        Media(widget.channel.url),
        play: true,
      );

      if (!mounted) return;

      setState(() {
        _loading = false;
        _playing = true;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _loading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }

  Future<void> _stop() async {
    await _player.stop();

    if (!mounted) return;

    setState(() {
      _playing = false;
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Widget _buildLogo() {
    if (widget.channel.logo.startsWith('http')) {
      return Image.network(
        widget.channel.logo,
        width: 140,
        height: 140,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            Icons.radio,
            size: 120,
          );
        },
      );
    }

    return Image.asset(
      widget.channel.logo,
      width: 140,
      height: 140,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(
          Icons.radio,
          size: 120,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.channel.name),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLogo(),

              const SizedBox(height: 24),

              Text(
                widget.channel.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                widget.channel.description,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 40),

              if (_loading)
                const CircularProgressIndicator()
              else
                ElevatedButton.icon(
                  onPressed: _playing ? _stop : _play,
                  icon: Icon(
                    _playing ? Icons.stop : Icons.headphones,
                  ),
                  label: Text(
                    _playing ? "Parar" : "Ouvir",
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}