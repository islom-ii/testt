import 'package:flutter/material.dart';

class MembersScreen extends StatelessWidget {
  const MembersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Участники'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            MemberCard(
              name: 'Nayeon',
              imageUrl: 'https://i.ytimg.com/vi/5StX7v97vwA/maxresdefault.jpg',
              age: '28',
            ),
            MemberCard(
              name: 'Jeongyeon',
              imageUrl: 'https://avatars.mds.yandex.net/i?id=495cf0aa144d4b3bdde299ebea17a17e_l-12647581-images-thumbs&n=13',
              age: '27',
            ),
            MemberCard(
              name: 'Momo',
              imageUrl: 'https://n1s1.hsmedia.ru/09/a6/6b/09a66ba20c5e6dcbf1e0ad19fba3a207/600x600_1_b54ae89f55f6f3389e1563dd130b1c35@2048x2048_0xP7OUDlEk_6834488976589301435.jpg.webp',
              age: '26',
            ),
            MemberCard(
              name: 'Sana',
              imageUrl: 'https://i.ytimg.com/vi/wo1S5RM9CBM/maxresdefault.jpg',
              age: '29',
            ),
            MemberCard(
              name: 'Jihyo',
              imageUrl: 'https://i.ytimg.com/vi/nmMffGwx5L8/maxresdefault.jpg',
              age: '28',
            ),
            MemberCard(
              name: 'Mina',
              imageUrl: 'https://lh3.googleusercontent.com/5pAaKH1oipBGO2BeaIFO-XI6qqPQtVho0Ie_PvsvgB0yl47OzS0HyQPvGKVT2R59L8-ido8_sALHRp0xeEX9fPmA3Y9lfcAL=nu-e365-rj-q80-w925',
              age: '26',
            ),
          ],
        ),
      ),
    );
  }
}

class MemberCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String age;

  const MemberCard({
    required this.name,
    required this.imageUrl,
    required this.age,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(
              name: name,
              age: age,
              city: 'Seoul',
              height: '165 cm',
              weight: '48 kg',
              group: 'TWICE',
              imageUrl: imageUrl,
            ),
          ),
        );
      },
      child: Card(
        child: Row(
          children: [
            Image.network(
              imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Возраст: $age',
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  final String name;
  final String age;
  final String city;
  final String height;
  final String weight;
  final String group;
  final String imageUrl;

  const DetailsScreen({
    required this.name,
    required this.age,
    required this.city,
    required this.height,
    required this.weight,
    required this.group,
    required this.imageUrl,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.network(imageUrl, width: 200, height: 200, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text('Возраст: $age'),
            Text('Город: $city'),
            Text('Рост: $height'),
            Text('Вес: $weight'),
            Text('Группа: $group'),
          ],
        ),
      ),
    );
  }
}