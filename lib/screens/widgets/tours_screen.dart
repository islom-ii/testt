import 'package:flutter/material.dart';
class ToursScreen extends StatelessWidget {
  const ToursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Оформление заказа'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '1. Выбрать способ оплаты',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            RadioListTile(
              value: 1,
              groupValue: 1,
              onChanged: (_) {},
              title: const Text('VISA'),
            ),

            RadioListTile(
              value: 2,
              groupValue: 1,
              onChanged: (_) {},
              title: const Text('MasterCard'),
            ),

            RadioListTile(
              value: 3,
              groupValue: 1,
              onChanged: (_) {},
              title: const Text('Наличными'),
            ),

            const SizedBox(height: 20),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Город',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Улица',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Телефон',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              '3. VISA',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Номер карты',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Владелец карты',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Valid thru',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            const TextField(
              decoration: InputDecoration(
                labelText: 'CVC',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Купить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}