import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Пример покупки',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PurchaseScreen(),
    );
  }
}

class PurchaseScreen extends StatelessWidget {
  void _showPaymentFailed(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('Оплата не прошла'),
      backgroundColor: Colors.red,
      duration: Duration(seconds: 3),
      action: SnackBarAction(
        label: 'ОК',
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        },
      ),
    ),
  );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Страница покупки'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showPaymentFailed(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            textStyle: TextStyle(fontSize: 18),
          ),
          child: Text('Купить'),
        ),
      ),
    );
  }
}
