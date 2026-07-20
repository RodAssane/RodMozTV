import 'package:flutter/material.dart';

void main() {
  runApp(const RodMozTV());
}

class RodMozTV extends StatelessWidget {
  const RodMozTV({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RodMozTV',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xff0B0F14),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomePage(),
    );
  }
}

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
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Órgãos de Comunicação Social de Moçambique na Internet, num só lugar.",
              style: TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 40),

            _menu(Icons.tv, "Televisão"),

            _menu(Icons.radio, "Rádio"),

            _menu(Icons.newspaper, "Notícias"),

            _menu(Icons.podcasts, "Podcasts"),

            _menu(Icons.favorite, "Favoritos"),
          ],
        ),
      ),
    );
  }

  Widget _menu(IconData icon, String title) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}