import 'package:flutter/material.dart';
import '../../core/models/channel.dart';

class ChannelCard extends StatelessWidget {
  final Channel channel;
  final VoidCallback onTap;

  const ChannelCard({
    super.key,
    required this.channel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        leading: const Icon(
          Icons.live_tv,
          color: Colors.green,
        ),
        title: Text(
          channel.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(channel.category),
        trailing: const Icon(Icons.play_circle_fill),
        onTap: onTap,
      ),
    );
  }
}