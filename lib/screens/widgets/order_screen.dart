import 'package:flutter/material.dart';

class OrderScreen extends StatefulWidget {
final int totalPrice;

const OrderScreen({
super.key,
required this.totalPrice,
});

@override
State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
String paymentMethod = 'VISA';

final cityController = TextEditingController();
final addressController = TextEditingController();
final phoneController = TextEditingController();
final cardController = TextEditingController();
final ownerController = TextEditingController();
final validController = TextEditingController();
final cvcController = TextEditingController();

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Оформление заказа'),
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(16),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [

        const Text(
          '1. Выберите способ оплаты',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        RadioListTile<String>(
          title: const Text('VISA'),
          value: 'VISA',
          groupValue: paymentMethod,
          onChanged: (value) {
            setState(() {
              paymentMethod = value!;
            });
          },
        ),

        RadioListTile<String>(
          title: const Text('MasterCard'),
          value: 'MasterCard',
          groupValue: paymentMethod,
          onChanged: (value) {
            setState(() {
              paymentMethod = value!;
            });
          },
        ),

        RadioListTile<String>(
          title: const Text('Наличными'),
          value: 'Cash',
          groupValue: paymentMethod,
          onChanged: (value) {
            setState(() {
              paymentMethod = value!;
            });
          },
        ),

        const SizedBox(height: 20),

        const Text(
          '2. Адрес и телефон',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        TextField(
          controller: cityController,
          decoration: const InputDecoration(
            labelText: 'Город',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 10),

        TextField(
          controller: addressController,
          decoration: const InputDecoration(
            labelText: 'Улица, дом, квартира',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 10),

        TextField(
          controller: phoneController,
          decoration: const InputDecoration(
            labelText: 'Телефон',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 20),

        if (paymentMethod != 'Cash')
          Column(
            children: [

              TextField(
                controller: cardController,
                decoration: const InputDecoration(
                  labelText: 'Номер карты',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: ownerController,
                decoration: const InputDecoration(
                  labelText: 'Владелец карты',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: validController,
                decoration: const InputDecoration(
                  labelText: 'Valid Thru',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: cvcController,
                decoration: const InputDecoration(
                  labelText: 'CVC',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),

        const SizedBox(height: 30),

        Text(
          'Всего: ${widget.totalPrice} сом',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 30),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Успешно'),
                  content: const Text(
                    'Ваш заказ оформлен!',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
            child: const Text('Купить'),
          ),
        ),
      ],
    ),
  ),
);

}
}
