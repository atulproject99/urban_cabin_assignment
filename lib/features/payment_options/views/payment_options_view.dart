import 'package:flutter/material.dart';

class PaymentOptionsView extends StatelessWidget {
  const PaymentOptionsView({super.key});
  static const String path = '/payment-options';
  static const String name = 'payment-options';
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Payment options view')));
  }
}
