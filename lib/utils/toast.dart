import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class Toast {
  Color bgColor = const Color(0xffFFFFFF);

  tostMessage(context, msg) {
    toastification.show(
      context: context, // optional if you use ToastificationWrapper
      title: Text('$msg'),
      autoCloseDuration: const Duration(seconds: 3),
      style: ToastificationStyle.simple,
      backgroundColor: bgColor,
      showProgressBar: false,
      alignment: Alignment.bottomCenter,
    );
  }

  // success
  successToastMessage(context, msg) {
    toastification.show(
      context: context, // optional if you use ToastificationWrapper
      title: Text('$msg'),
      autoCloseDuration: const Duration(seconds: 3),
      type: ToastificationType.success,
      style: ToastificationStyle.minimal,
      backgroundColor: bgColor,
      showProgressBar: false,
    );
  }

  // warn
  warnToastMessage(context, msg) {
    toastification.show(
      context: context, // optional if you use ToastificationWrapper
      title: Text('$msg'),
      autoCloseDuration: const Duration(seconds: 3),
      type: ToastificationType.warning,
      style: ToastificationStyle.minimal,
      backgroundColor: bgColor,
      showProgressBar: false,
    );
  }

  // info
  infoToastMessage(context, msg) {
    toastification.show(
      context: context, // optional if you use ToastificationWrapper
      title: Text('$msg'),
      autoCloseDuration: const Duration(seconds: 3),
      type: ToastificationType.info,
      style: ToastificationStyle.minimal,
      backgroundColor: bgColor,
      showProgressBar: false,
    );
  }

  // error
  errorToastMessage(context, msg) {
    toastification.show(
      context: context, // optional if you use ToastificationWrapper
      title: Text('$msg'),
      autoCloseDuration: const Duration(seconds: 3),
      type: ToastificationType.error,
      style: ToastificationStyle.minimal,
      backgroundColor: bgColor,
      showProgressBar: false,
    );
  }
}
