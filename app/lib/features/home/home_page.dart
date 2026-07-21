import 'package:flutter/material.dart';
import '../tv/tv_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("RodMozTV"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Órgãos de Comunicação Social de Moçambique na Internet, num só lugar.",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              icon: const Icon(Icons.tv),
              label: const Text("Televisão"),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const TvPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.radio),
              label: const Text("Rádio"),
              onPressed: () {},
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.newspaper),
              label: const Text("Notícias"),
              onPressed: () {},
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.podcasts),
              label: const Text("Podcasts"),
              onPressed: () {},
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.favorite),
              label: const Text("Favoritos"),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}