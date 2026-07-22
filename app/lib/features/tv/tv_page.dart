import 'package:flutter/material.dart';

import '../../core/models/channel.dart';
import '../../core/services/channels_repository.dart';
import 'channel_card.dart';
import 'player_page.dart';

class TvPage extends StatelessWidget {
  const TvPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Televisão"),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Channel>>(
        future: ChannelsRepository.getChannels(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Erro ao carregar canais.",
                textAlign: TextAlign.center,
              ),
            );
          }

          final channels = snapshot.data ?? [];

          if (channels.isEmpty) {
            return const Center(
              child: Text("Nenhum canal encontrado."),
            );
          }

          return ListView.builder(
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
          );
        },
      ),
    );
  }
}