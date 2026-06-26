import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final String name;
  final int age;
  final String city;
  final String height;
  final String weight;
  final String image;

  const DetailsScreen({
    super.key,
    required this.name,
    required this.age,
    required this.city,
    required this.height,
    required this.weight,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(
              image,
              height: 250,
            ),
            const SizedBox(height: 20),

            Text(
              name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text('Возраст: $age'),
            Text('Рост: $height'),
            Text('Вес: $weight'),
            Text('Город: $city'),
          ],
        ),
      ),
    );
  }
}