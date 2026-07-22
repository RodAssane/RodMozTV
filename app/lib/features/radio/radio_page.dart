import 'package:flutter/material.dart';

import '../../core/models/channel.dart';
import '../../core/services/radio_repository.dart';
import '../tv/channel_card.dart';
import 'radio_player_page.dart';

class RadioPage extends StatelessWidget {
  const RadioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rádio"),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Channel>>(
        future: RadioRepository.getRadios(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Erro ao carregar rádios.\n\n${snapshot.error}",
                textAlign: TextAlign.center,
              ),
            );
          }

          final stations = snapshot.data ?? [];

          if (stations.isEmpty) {
            return const Center(
              child: Text("Nenhuma rádio encontrada."),
            );
          }

          return ListView.builder(
            itemCount: stations.length,
            itemBuilder: (context, index) {
              final station = stations[index];

              return ChannelCard(
                channel: station,
                buttonText: "Ouvir",
                buttonIcon: Icons.headphones,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RadioPlayerPage(
                        channel: station,
                      ),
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