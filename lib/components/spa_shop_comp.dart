import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/global_fun.dart';

class SpaShopComp {

 Widget shimmerEffect(context, ) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      // controller: controller,
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount:
            GlobalFunctions().isTablet(context) ? 4 : 2, // Number of columns
        crossAxisSpacing: 8.0, // Spacing between columns
        mainAxisSpacing: 20, // Spacing between rows
        childAspectRatio: GlobalFunctions().isTablet(context)
            ? 0.8
            : 0.63, // Width to height ratio of each item
      ),
      itemCount: 10, // Number of items in the grid
      itemBuilder: (context, index) {
        return buildShimmerBody();
      },
    );
  }

  Widget buildShimmerBody() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: priBg,
        ),
      ),
      // child: Container(
      //   height: height,
      //   width: width,
      //   margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      //   padding: const EdgeInsets.all(0),
      //   decoration: BoxDecoration(
      //     color: Colors.white,
      //     borderRadius: BorderRadius.circular(10),
      //   ),
      // ),
    );
  }

   // shimmer effect card.
  Widget buildShimmerBody2(context) {
    return AspectRatio(
      aspectRatio: GlobalFunctions().isTablet(context) ? 0.8 : 0.63,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: priBg,
          ),
        ),
      ),
    );
  }

}