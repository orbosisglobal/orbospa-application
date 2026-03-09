import 'package:flutter/material.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/global_fun.dart';
import 'package:spaclubapp/widgets/text.dart';

class Coupons extends StatefulWidget {
  const Coupons({super.key});

  @override
  State<Coupons> createState() => _CouponsState();
}

class _CouponsState extends State<Coupons> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: priBg),
        backgroundColor: pri,
          title: TextWidget(text: "Coupons",color:priBg,fontsize: titleMedium+2,fontWeight: bold,)),
      body: GlobalFunctions().buildEmptyList("No Coupons available","Check back later",icon: Icons.card_giftcard),
    );
  }

}
