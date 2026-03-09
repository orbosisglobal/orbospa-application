import 'package:flutter/material.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          iconTheme: IconThemeData(color: priBg),
          backgroundColor: pri,
          title: TextWidget(text: "Notifications",color:priBg,fontsize: titleMedium+2,fontWeight: bold,)),
      body: SizedBox(
        height: h,
        width: w,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.notifications_none, size: 80, color: Colors.grey.shade400),
            SizedBox(height: 20),
            TextWidget(text: 'No Notifications',fontsize: bodyLarge,fontWeight: bold,),
            SizedBox(height: 10),
            TextWidget(text: 'You have no notification yet',fontsize: bodyMedium,fontWeight: normal,),
          ],
        ),
      ),
    );
  }
}
