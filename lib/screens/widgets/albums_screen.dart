import 'package:flutter/material.dart';
import 'tours_screen.dart';

class AlbumsScreen extends StatelessWidget {
  const AlbumsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Альбомы'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        children: [
          albumCard(
            context,
            'Likey',
            '1500 сом',
          ),
          albumCard(
            context,
            'Feel Special',
            '2000 сом',
          ),
          albumCard(
            context,
            'Formula of Love',
            '2500 сом',
          ),
          albumCard(
            context,
            'Ready To Be',
            '3000 сом',
          ),
        ],
      ),
    );
  }

  Widget albumCard(
    BuildContext context,
    String title,
    String price,
  ) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.album,
              size: 70,
              color: Colors.pink,
            ),
            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(price),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ToursScreen(),
                  ),
                );
              },
              child: const Text('Купить'),
            ),
          ],
        ),
      ),
    );
  }
}