import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:spaclubapp/typography.dart';

class LoadersUtils {

  // Build Steched Dots Loader
  Widget buildStrechedDotsLoader() {
    return Scaffold(
      backgroundColor: priBg,
      body: Center(
        child: LoadingAnimationWidget.inkDrop(
          color: const Color(0xFFB338D9),
          size: 50,
        ),
      ),
    );
  }

  //
  Widget buildHexagonDotsLoader() {
    return Center(
      child: LoadingAnimationWidget.hexagonDots(
        color: const Color(0xFFB338D9),
        size: 50,
      ),
    );
  }

  // Build Steched Dots small loader
  Widget buildStrechedDotsSmallLoader() {
    return Scaffold(
      backgroundColor: priBg,
      body: Center(
        child: LoadingAnimationWidget.inkDrop(
          color: const Color(0xFFB338D9),
          size: 30,
        ),
      ),
    );
  }

  // Build Streched Dots small loader
  Widget buildFlickrLoader() {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: LoadingAnimationWidget.flickr(
          leftDotColor: const Color(0xff295F98),
          rightDotColor: const Color(0xffCDC2A5),
          size: 20,
        ),
      ),
    );
  }

  // Build discreteCircular Loader
  Widget buildDiscreteCircularLoader() {
    return Scaffold(
      backgroundColor: priBg,
      body: Center(
        child: LoadingAnimationWidget.inkDrop(
          color: const Color(0xFFB338D9),
          size: 50,
        ),
      ),
    );
  }

  // Build discreteCircular Loader
  Widget buildDiscreteCircularLoader1() {
    return Center(
      child: LoadingAnimationWidget.inkDrop(
        color: const Color(0xFFB338D9),
        size: 50,
      ),
    );
  }
}
