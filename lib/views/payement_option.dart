import 'package:flutter/material.dart';
import 'package:spaclubapp/widgets/text.dart';

class PaymentOption extends StatelessWidget {
  const PaymentOption({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextWidget(text: "Payment option")
        ],
      ),
    );
  }
}
