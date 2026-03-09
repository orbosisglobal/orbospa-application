import 'package:flutter/material.dart';
import 'package:flutter_platform_alert/flutter_platform_alert.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class Alerts {
  // Fucntion to show the success alert
  void successAlert(context, text, onTap) {
    QuickAlert.show(
      barrierDismissible: false,
      context: context,
      type: QuickAlertType.success,
      text: text,
      onConfirmBtnTap: onTap,
      // confirmBtnColor: pri,
    );
  }

  // Function to show the error alert
  void errorAlert(context, text, onTap) {
    QuickAlert.show(
      barrierDismissible: false,
      context: context,
      type: QuickAlertType.error,
      text: text,
      confirmBtnTextStyle: TextStyle(
        fontSize: bodyLarge,
        fontWeight: semiBold,
        color: priBg,
      ),
      onConfirmBtnTap: onTap,
      confirmBtnColor: secText,
    );
  }

  // Function to show the info alert
  void infoAlert(context, text, onTap) {
    QuickAlert.show(
      barrierDismissible: false,
      context: context,
      type: QuickAlertType.info,
      text: text,
      confirmBtnTextStyle: TextStyle(
        fontSize: bodyLarge,
        fontWeight: semiBold,
        color: priBg,
      ),
      onConfirmBtnTap: onTap,
      confirmBtnColor: secText,
    );
  }

  // Function to show the warning alert
  void confirmAlert(context, text, onConfrmTap, onCancelTap) async {
    QuickAlert.show(
      barrierDismissible: false,
      context: context,
      type: QuickAlertType.confirm,
      text: text,
      cancelBtnText: 'Not Now',
      onCancelBtnTap: onCancelTap,
      cancelBtnTextStyle: const TextStyle(
        fontSize: bodyLarge,
        fontWeight: semiBold,
        color: Colors.blueGrey,
      ),
      confirmBtnText: 'Yes',
      confirmBtnTextStyle: TextStyle(
        fontSize: bodyLarge,
        fontWeight: semiBold,
        color: priBg,
      ),
      onConfirmBtnTap: onConfrmTap,
      // confirmBtnColor: pri,
    );
  }

  // Function to show the location alert
  void showLocationDisabledAlert(BuildContext context) async {

    // showModalBottomSheet(
    //   isDismissible: false,
    //   context: context,
    //   backgroundColor: Colors.transparent,
    //   builder: (BuildContext context) {
    //     return SafeArea(
    //       bottom: true,
    //       child: AnimatedContainer(
    //         duration: const Duration(seconds: 1),
    //         height: 310,
    //         decoration: BoxDecoration(
    //           color: priBg,
    //           borderRadius: const BorderRadius.only(
    //             topLeft: Radius.circular(12),
    //             topRight: Radius.circular(12),
    //           ),
    //         ),
    //         child: Padding(
    //           padding: const EdgeInsets.all(10),
    //           child: Column(
    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //             children: [
    //               Column(
    //                 children: [
    //                   Image.asset(
    //                     'assets/general/allowlocation.png',
    //                     height: 100,
    //                     width: double.infinity,
    //                   ),
    //                   const SizedBox(height: 10),
    //                   TextWidget(
    //                     text: "Location permission not enabled",
    //                     color: priText,
    //                     fontWeight: semiBold,
    //                     fontsize: headlineMedium - 8,
    //                   ),
    //                   TextWidget(
    //                     text: "Please enable location permission for better delivery experience",
    //                     color: secText,
    //                     fontWeight: normal,
    //                     fontsize: bodyMedium,
    //                     textAlign: TextAlign.center,
    //                   ),
    //                 ],
    //               ),
    //               const SizedBox(height: 10),
    //               Column(
    //                 children: [
    //                   InkWell(
    //                     onTap: () async {
    //                       Navigator.of(context).pop();
    //                       await Geolocator.openLocationSettings();
    //                     },
    //                     child: Container(
    //                       width: double.infinity,
    //                       height: 50,
    //                       decoration: BoxDecoration(
    //                         borderRadius: BorderRadius.circular(8),
    //                         color: const Color(0xffe23461),
    //                       ),
    //                       child: Center(
    //                         child: TextWidget(
    //                           text: "Continue",
    //                           color: priBg,
    //                           fontWeight: semiBold,
    //                           fontsize: bodyLarge,
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                   const SizedBox(height: 20),
    //                   InkWell(
    //                     onTap: () => Navigator.pop(context),
    //                     child: const Center(
    //                       child: TextWidget(
    //                         text: "Do Not Allow",
    //                         color: Color(0xffe23461),
    //                         fontWeight: semiBold,
    //                         fontsize: bodyLarge,
    //                       ),
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ],
    //           ),
    //         ),
    //       ),
    //     );
    //   },
    // );
  }

  // Function to show the alert loader
  showAlertLoader(context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      // Prevents dialog from closing on tapping outside
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: SizedBox(
            width: 50, // Custom width for the Dialog
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                // Makes the Row take minimal space
                children: [
                  LoadingAnimationWidget.discreteCircle(
                    color: Colors.blue,
                    size: 40,
                  ),
                  const SizedBox(width: 20),
                  const Text('Loading...'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Function to show the unauthorized alert
  noInternetAlert(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: priBg,
          content: AnimatedContainer(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            duration: const Duration(seconds: 1),
            height: 200,
            width: double.infinity,
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset(
                    'assets/general/nowifi.png',
                    height: 100,
                    width: 100,
                  ),
                  const TextWidget(
                    text: "No Network Connection.",
                    fontsize: bodyMedium,
                    fontWeight: semiBold,
                  ),
                  Divider(color: dividerColor),
                  GestureDetector(
                    onTap: () {
                      if (isConnected) {
                        Navigator.pop(context);
                      }
                    },
                    child: TextWidget(
                      text: 'Retry',
                      fontWeight: semiBold,
                      fontsize: bodyMedium,
                      color: priText,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // actions: [
          //   TextButton(
          //     onPressed: () {},
          //     child: const TextWidget(
          //       text: "Okay",
          //       // color: pri,
          //       fontWeight: FontWeight.w500,
          //       fontsize: bodyMedium,
          //     ),
          //   ),
          // ],
        );
      },
    );
  }

  // payment failed Alert
  void paymentErrorAlert(context, title, text, onTap) {
    QuickAlert.show(
      barrierDismissible: false,
      context: context,
      type: QuickAlertType.error,
      title: title,
      text: text,
      confirmBtnTextStyle: TextStyle(
        fontSize: bodyLarge,
        fontWeight: semiBold,
        color: priBg,
      ),
      onConfirmBtnTap: onTap,
      confirmBtnColor: secText,
    );
  }

  // order reject alert
  void orderRejectAlert(context) async {
    await FlutterPlatformAlert.showAlert(
      windowTitle: "Information",
      text: 'This option is not available, it is under development.',
      alertStyle: AlertButtonStyle.ok,
    );
  }
}
