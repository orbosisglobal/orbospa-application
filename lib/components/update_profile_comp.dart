import 'package:flutter/material.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class UpdateProfileComp {
  Widget buildModelPopUp(icon, txt) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  color: Colors.blueGrey,
                  size: 24,
                ),
                const SizedBox(width: 20),
                TextWidget(
                  text: txt,
                  fontsize: bodyLarge,
                  fontWeight: semiBold,
                  letterspacing: 1,
                )
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }

  Widget buildLogoutBttn() {
    return Container(
      height: 40,
      width: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: pri,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextWidget(
            text: 'Logout ',
            fontsize: bodyMedium,
            fontWeight: semiBold,
            color: priBg,
          ),
          Icon(
            Icons.login_rounded,
            size: 22,
            color: priBg,
          ),
        ],
      ),
    );
  }

  Widget buildDeleteBttn() {
    return Container(
      height: 40,
      width: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.red,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextWidget(
            text: 'Delete',
            fontsize: bodyMedium,
            fontWeight: semiBold,
            color: priBg,
          ),
          const SizedBox(width: 5),
          Icon(
            Icons.delete,
            size: 22,
            color: priBg,
          ),
        ],
      ),
    );
  }
}
