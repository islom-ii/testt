import 'package:flutter/material.dart';
  
class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  Widget buildCard(
    String image,
    String title,
    String description,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(image),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(description),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Лента'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildCard(
            'https://0.soompi.io/wp-content/uploads/2020/10/26100117/TWICE5.jpg',
            'TWICE',
            'Популярная корейская группа',
          ),
          buildCard(
            'https://images.gmanews.tv/webpics/2025/06/Twice_This_is_For_concert_PH_October_2025_2025_06_09_12_28_13.jpg',
            'Nayeon',
            'Главная вокалистка',
          ),
          buildCard(
            'https://i.ytimg.com/vi/0S8o90Td_50/maxresdefault.jpg',
            'Jeongyeon',
            'Участница группы',
          ),
          buildCard(
            'https://i.ytimg.com/vi/JadD3CrZ2dQ/maxresdefault.jpg',
            'Momo',
            'Главный танцор',
          ),
          buildCard(
            'https://images.thevoicemag.ru/upload/img_cache/949/949d4bb16bba7c5def2010033a5a094a_cropped_510x638.webp',
            'Sana',
            'Вокалистка группы',
          ),
        ],
      ),
    );
  }
}