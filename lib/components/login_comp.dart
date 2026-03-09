import 'package:flutter/material.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/typography.dart';

class LoginComp{

  Widget buildLogo() {
    return Positioned(
      top: 20,
      child: CircleAvatar(
        radius: 40,
        backgroundColor: Colors.white,
        backgroundImage:
        AssetImage(logoImg), // replace with your logo
      ),
    );
  }

  Widget continueBttn(){
    return Container(
      height: 50,
      width: 320,
      decoration: BoxDecoration(
          color: Colors.purple, borderRadius: BorderRadius.circular(30)),
      child: Center(
          child: Text(
            'Continue',
            style: TextStyle(fontSize: bodyMedium, color: priBg),
          )),
    );
  }

}