import 'package:flutter/material.dart';

class CheckoutView extends StatelessWidget {
  const CheckoutView({super.key});
  static const String path = '/checkout';
  static const String name = 'checkout';
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Checkout view')));
  }
}
