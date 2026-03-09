import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

import 'alerts.dart';

class GlobalFunctions {
  Position? currentPosition;

  String capitalize(String s) => s[0].toUpperCase() + s.substring(1);

  Widget buildEmptyList(text1, text2, {image, icon}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          image != null
              ? SizedBox(
              height: 150,
              width: 150,
              child: Image.asset(
                image,
                filterQuality: FilterQuality.high,
                fit: BoxFit.cover,
              ))
              : Icon(icon, size: 80, color: pri),
          SizedBox(height: 10),
          TextWidget(
            text: text1,
            fontsize: bodyLarge,
            fontWeight: medium,
            color: secText,
          ),
          TextWidget(
            text: text2,
            fontsize: bodySmall,
            fontWeight: medium,
            color: secText,
          ),
        ],
      ),
    );
  }

  bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 600;
  }

  bool isMobile(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width < 600;
  }

  bool isPortrait(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  Widget dashWidth() {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        const dashWidth = 10.0;
        const dashHeight = 2.0;
        final dashCount = (boxWidth / (2 * dashWidth)).floor();
        return Flex(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
          children: List.generate(dashCount, (_) {
            return const SizedBox(
              width: dashWidth,
              height: dashHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.black12),
              ),
            );
          }),
        );
      },
    );
  }

  // ─────────────────────────────────────────────────────────
  //  FIXED: Pehle permission maango, phir location check karo
  //  Pehle: location off hoti thi toh permission hi nahi maangta tha
  //  Ab: chahe location on ho ya off — permission hamesha maangega
  // ─────────────────────────────────────────────────────────
  Future<bool> handleLocationPermission(BuildContext context) async {
    LocationPermission permission;

    // STEP 1: Pehle permission check karo — location on/off se pehle
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      // Permission nahi di abhi tak — maango
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // User ne deny kiya
        Alerts().showLocationDisabledAlert(context);
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // User ne permanently deny kiya — settings mein jaana padega
      Alerts().showLocationDisabledAlert(context);
      return false;
    }

    // STEP 2: Permission mil gayi — ab location service check karo
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Permission hai but location off hai — alert dikhao
      Alerts().showLocationDisabledAlert(context);
      return false;
    }

    return true;
  }

  Future<bool> getCurrentPosition(BuildContext context) async {
    final hasPermission = await handleLocationPermission(context);

    if (!hasPermission) {
      return false;
    } else {
      await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high)
          .then((Position position) {
        currentPosition = position;
        latitude = currentPosition!.latitude.toString();
        longitude = currentPosition!.longitude.toString();
      });
      return true;
    }
  }
}