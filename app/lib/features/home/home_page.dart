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
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Órgãos de Comunicação Social de Moçambique na Internet, num só lugar.",
            style: TextStyle(fontSize: 18),
          ),

          const SizedBox(height: 30),

          _menu(
            context,
            Icons.tv,
            "Televisão",
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TvPage(),
                ),
              );
            },
          ),

          _menu(
            context,
            Icons.radio,
            "Rádio",
            () {},
          ),

          _menu(
            context,
            Icons.newspaper,
            "Notícias",
            () {},
          ),

          _menu(
            context,
            Icons.podcasts,
            "Podcasts",
            () {},
          ),

          _menu(
            context,
            Icons.favorite,
            "Favoritos",
            () {},
          ),
        ],
      ),
    );
  }

  Widget _menu(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}