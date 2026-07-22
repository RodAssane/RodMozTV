import 'package:flutter/material.dart';

import '../radio/radio_page.dart';
import '../tv/tv_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("RodMozNetTV"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              "assets/images/banner.png",
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 20),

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
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RadioPage(),
                ),
              );
            },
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
      elevation: 6,
      margin: const EdgeInsets.only(bottom: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 10,
        ),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: Colors.green,
          child: Icon(
            icon,
            color: Colors.white,
            size: 30,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          size: 30,
        ),
        onTap: onTap,
      ),
    );
  }
}