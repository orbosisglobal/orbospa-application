import 'package:flutter/material.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class ProfileComp {

  // When User not Login
  Widget buildHeaderContainerWithoutLogin() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          text: "My account",
          fontsize: headlineSmall,
          fontWeight: semiBold,
        ),
        TextWidget(
          text: "Log in or sign up to view your complete profile",
          fontsize: bodyMedium,
          fontWeight: normal,
        ),
      ],
    );
  }

  // build continue button
  Widget buildContinueButton(context) {
    return Container(
      height: 45,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xff78B3CE),
        border: Border.all(
          width: 1,
          color: const Color(0xff78B3CE),
          style: BorderStyle.solid,
        ),
      ),
      child: Center(
        child: TextWidget(
          text: "Sign in",
          color: priBg,
          fontsize: bodyLarge,
          fontWeight: semiBold,
        ),
      ),
    );
  }

  // build logout button
  Widget buildLogoutButton() {
    return Container(
      height: 45,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xff78B3CE),
        border: Border.all(
          width: 1,
          color: const Color(0xff78B3CE),
          style: BorderStyle.solid,
        ),
      ),
      child: Center(
        child: TextWidget(
          text: "Logout",
          color: priBg,
          fontsize: bodyLarge,
          fontWeight: semiBold,
        ),
      ),
    );
  }

  // build your info title
  Widget buildYourInfoTitle() {
    return TextWidget(
      text: "Your Information",
      fontsize: bodyLarge,
      fontWeight: semiBold,
      color: secText,
    );
  }

  // build your info title
  Widget buildOtherInfoTitle() {
    return TextWidget(
      text: "Other Information",
      fontsize: bodyLarge,
      fontWeight: semiBold,
      color: secText,
    );
  }

  // build version
  Widget buildVersion(version) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const TextWidget(
            text: "QikLet",
            color: Colors.grey,
            fontsize: 30,
            fontWeight: FontWeight.w900,
          ),
          TextWidget(
            text: "v$version",
            color: Colors.grey,
            fontsize: 15,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
