import 'package:flutter/material.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class Button {
  // build elevated button
  Widget buildElevatedButton(text, bgColor, textColor,Function()? onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: TextWidget(
        text: text,
        color: textColor,
        fontsize: bodyMedium,
        fontWeight: semiBold,
      ),
    );
  }

  Widget buildBttn(text,color,Function()? onTap){
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: color,borderRadius: BorderRadius.circular(10)),
        height: 50,
        width: double.infinity,
        child: Center(child: TextWidget(text: text,fontsize: bodyMedium,fontWeight: bold,color: priBg,)),
      ),
    );
  }
}
