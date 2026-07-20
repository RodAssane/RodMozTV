import 'package:flutter/material.dart';

import '../../core/services/channels_repository.dart';
import 'channel_card.dart';
import 'player_page.dart';

class TvPage extends StatelessWidget {
  const TvPage({super.key});

  @override
  Widget build(BuildContext context) {
    final channels = ChannelsRepository.channels;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Televisão"),
      ),
      body: ListView.builder(
        itemCount: channels.length,
        itemBuilder: (context, index) {
          final channel = channels[index];

          return ChannelCard(
            channel: channel,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PlayerPage(channel: channel),
                ),
              );
            },
          );
        },
      ),
    );
  }
}