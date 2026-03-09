import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/utils/toast.dart';
import 'package:spaclubapp/widgets/text.dart';

class CartComp {
  Color bgColor = const Color(0xff003032);
  Color bgColor1 = const Color(0xffF29F58);
  // Build Schedulry Delivery Title Text
  Widget buildTitleText(dataController) {
    return Padding(
      padding: const EdgeInsets.only(
          top: 15.0, left: 10.0, right: 10.0, bottom: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextWidget(
            text: blinkitIn,
            fontsize: bodyLarge,
            fontWeight: semiBold,
            letterspacing: 1,
          ),
          TextWidget(
            letterspacing: 1,
            text: "Shipment of ${dataController.getTotalCartCount()} items",
            fontsize: bodySmall,
            fontWeight: light,
          ),
        ],
      ),
    );
  }

  // Build Instant DeliveryTitle Text
  Widget buildTitle1Text(dataController) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // TextWidget(
          //   letterspacing: 1,
          //   text: "Shipment of ${dataController.getTotalCartCount()} items",
          //   fontsize: bodyMedium,
          //   fontWeight: semiBold,
          //   color: secText,
          // ),
        ],
      ),
    );
  }

  // Build Cart List
  Widget buildCartList(context,dataController) {
    return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: dataController.cartItems.length,
        itemBuilder: (BuildContext context, int index) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildImageComp(dataController, index),
                      ],
                    ),
                    buildNamePriceQuantity(context, dataController, index),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              )
            ],
          );
        });
  }

  buildNamePriceQuantity(context, dataController, index) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              text: "${dataController.cart[index].title}",
              fontsize: bodyMedium,
              fontWeight: medium,
              maxline: 1,
              oflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      text:
                      "${dataController.cartItem[index].price}",
                      fontsize: bodySmall,
                      color: priText,
                    ),
                    const SizedBox(height: 2),
                    // if (double.parse(offerprice) < double.parse(mrp))
                    //   Row(
                    //     children: [
                    //       TextWidget(
                    //         text: "$currencySymbol $offerprice",
                    //         fontsize: bodySmall,
                    //         fontWeight: medium,
                    //         color: priText,
                    //       ),
                    //       const SizedBox(width: 5),
                    //       TextWidget(
                    //         text: "$currencySymbol $mrp",
                    //         fontsize: bodySmall - 2,
                    //         fontWeight: medium,
                    //         color: secText,
                    //         textDecoration: TextDecoration.lineThrough,
                    //       ),
                    //     ],
                    //   ),
                    // if (double.parse(offerprice) == double.parse(mrp))
                    //   TextWidget(
                    //     text: "$currencySymbol $offerprice",
                    //     fontsize: bodySmall,
                    //     fontWeight: medium,
                    //     color: priText,
                    //   ),
                  ],
                ),
                buildCounterButton(context, dataController, index),
              ],
            )
          ],
        ),
      ),
    );
  }


  // Build Counter Button
  Widget buildCounterButton(context, dataController, index) {
    var item = dataController.cartItem[index];
    int count = dataController.cartItem[index]["cartCount"];
    return Container(
      width: 110,
      margin: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(12),
            bottomRight: Radius.circular(12),
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8)),
        color: Color(0xffbbea6f),
      ),
      height: 35,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          GestureDetector(
              onTap: () {
                dataController.removeProduct(dataController.cart[index]);
                dataController.responseUpdateItemCount(item["product_id"], item["variant"][0]["id"], item["shop_id"], count-1);
              },
              child: Icon(
                CupertinoIcons.minus_circle,
                color: bgColor,
                size: 26,
              )),
          TextWidget(
            text: dataController.cart[index]["cartCount"].toString(),
            color: bgColor,
            fontWeight: semiBold,
            fontsize: bodyLarge,
          ),
          GestureDetector(
              onTap: count < dataController.cart[dataController.matchAndGetIndex(dataController.cart[index])]["variant"][0]['inventory']
                  ? () {
                dataController.addProduct(dataController.cart[index]);
                dataController.responseUpdateItemCount(item["product_id"], item["variant"][0]["id"], item["shop_id"], count+1);
              }
                  : () {
                Toast().tostMessage(context, "Out of stock");
              },
              child: Icon(
                CupertinoIcons.add_circled,
                color: bgColor,
                size: 26,
              )),
        ],
      ),
    );
  }

  // Build Image View
  Widget buildImageComp(dataController, index) {
    return Container(
      height: 80,
      width: 80,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.black12,
            width: 1,
          )),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CachedNetworkImage(
          imageUrl:dataController.cartItems[index].image,
          placeholder: (context, url) => LoadersUtils().buildHexagonDotsLoader(),
          errorWidget: (context, url, error) => const Icon(Icons.error),
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  // Build Cancellation Policy
  Widget buildCancellationPolicy() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            text: cancellationPolicy,
            fontsize: bodyLarge,
            fontWeight: semiBold,
            letterspacing: 1,
          ),
          const SizedBox(height: 5),
          const TextWidget(
            text:
            "Orders cannot be cancelled once placed for delivery. In case of unexpected delays, a refund will be provided, if applicable.",
            fontsize: bodySmall,
            fontWeight: light,
            letterspacing: 1,
          ),
        ],
      ),
    );
  }

  // Build Bill Detail
  Widget buildBillDetail(context) {
    var dataController = Provider.of<DataProvider>(context, listen: false);
    var productDiscount = dataController.calculateSavings();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            text: billHeading,
            fontsize: bodyLarge,
            fontWeight: semiBold,
            letterspacing: 1,
          ),

          if (dataController.calculateSavings() != 0.0)
            const SizedBox(height: 5),

          // if (dataController.calculateSavings() != 0.0)buildBillDetailComp(currencySymbol, "MRP", "","$currencySymbol${dataController.calculateMrp().toString()}",true),

          if (dataController.calculateSavings() != 0.0)
            const SizedBox(height: 5),

          if (dataController.calculateSavings() != 0.0)
            buildTotalSaved(Icons.local_offer_rounded, "Product discount","$currencySymbol${productDiscount.toString()}"),
          const SizedBox(height: 5),

          buildBillDetailComp(currencySymbol, "Item total", "", "$currencySymbol${dataController.totalCartValue}",true),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // build note for free delivery
  Widget buildNoteForFreeDelivery(dataController, thresholdAmount) {
    var freeDelivery = double.parse(thresholdAmount) - dataController.totalCartValue;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "Add items worth ",
                  style: TextStyle(
                    fontSize: bodyMedium,
                    fontWeight: medium,
                    color: secText,
                  ),
                ),
                TextSpan(
                  text: "$currencySymbol$freeDelivery",
                  style: TextStyle(
                    fontSize: bodyMedium,
                    fontWeight: semiBold,
                    letterSpacing: 1,
                    color: priText,
                  ),
                ),
                TextSpan(
                  text: " to get free delivery",
                  style: TextStyle(
                      fontSize: bodyMedium,
                      fontWeight: medium,
                      color: secText,
                      overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          ),
          Image.asset(
            "assets/images/deliveryBoy.png",
            height: 30,
            width: 30,
          )
        ],
      ),
    );
  }

  // build total bill details
  buildTotalBillDetails(context, deliveryCharge, handlingCharge, thresholdAmount, platformFee, List<dynamic> offer) {
    var dataController = Provider.of<DataProvider>(context, listen: false);
    grandTotal = dataController.totalCartValue;
    var dc = double.parse(deliveryCharge.toString());
    var hc = double.parse(handlingCharge.toString());
    var ta = double.parse(thresholdAmount.toString());
    var pf = double.parse(platformFee.toString());
    var totalWithoutDelivery = grandTotal + hc + pf; //  * 1.03
    var totalWithDelivery = grandTotal + hc + dc + pf; //  * 1.03
    var withOutDelivery = totalWithoutDelivery * 0.03;
    var withDelivery = totalWithDelivery * 0.03;
    var productDiscount = dataController.totalCartValue > ta
        ? dataController.calculateSavings() + dc
        : dataController.calculateSavings();

    withOutDelivery = (withOutDelivery * 100).toInt() / 100;
    withDelivery = (withDelivery * 100).toInt() / 100;

    var grandTotalWithOutDelivery =(totalWithoutDelivery + withOutDelivery).toStringAsFixed(2);
    var grandTotalWithDelivery = (totalWithDelivery + withDelivery).toStringAsFixed(2);

    var totalHc = dataController.totalCartValue > ta
        ? hc + withOutDelivery
        : hc + withDelivery;
    var couponDiscount = 0.0;

    if(offer.isNotEmpty){
      couponDiscount = dataController.getSavedPrice(offer[0]);
      grandTotalWithOutDelivery = (double.parse(grandTotalWithOutDelivery) - couponDiscount).toStringAsFixed(2);
      grandTotalWithDelivery = (double.parse(grandTotalWithDelivery) - couponDiscount).toStringAsFixed(2);
      productDiscount = productDiscount + couponDiscount;
    }

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      backgroundColor: priBg,
      useSafeArea: true,
      builder: (BuildContext context) {
        return SafeArea(
          bottom: true,
          top: false,
          child: AnimatedContainer(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              duration: Durations.short1,
              width: double.infinity,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12), color: priBg),
              height: 350,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TextWidget(
                        text: "Total bill",
                        fontsize: bodyLarge,
                        fontWeight: semiBold,
                        letterspacing: 1,
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.clear_rounded),
                      )
                    ],
                  ),
                  // const SizedBox(height: 5),
                  Divider(color: dividerColor),
                  const SizedBox(height: 5),

                  // MRP
                  if (dataController.calculateMrp() != dataController.totalCartValue)
                    buildBillDetailComp(currencySymbol, "MRP", "$currencySymbol${dataController.calculateMrp().toString()}", "",true),
                  if (dataController.calculateMrp() != dataController.totalCartValue)
                    const SizedBox(height: 5),

                  // Item total
                  buildBillDetailComp(currencySymbol, "Item total", "", "$currencySymbol${dataController.totalCartValue}",true),
                  const SizedBox(height: 5),

                  // delivery charge
                  dataController.totalCartValue > ta
                      ? buildBillDetailComp(
                      Icons.delivery_dining,
                      "Delivery Charge",
                      "$currencySymbol${dc.toStringAsFixed(2)}",
                      "FREE",false)
                      : buildBillDetailComp(
                    Icons.delivery_dining,
                    "Delivery Charge",
                    "",
                    "$currencySymbol${dc.toStringAsFixed(2)}",false,
                  ),
                  const SizedBox(height: 5),

                  // Packaging charge
                  buildBillDetailComp(
                    Icons.shopping_bag,
                    "Handling Charge",
                    "",
                    "$currencySymbol${totalHc.toStringAsFixed(2)}",false,
                  ),
                  const SizedBox(height: 5),

                  // GST charge
                  if (dataController.totalCartValueGST > 0.0)
                    buildBillDetailComp(
                        Icons.home_repair_service,
                        "GST Charge",
                        "",
                        "$currencySymbol${dataController.totalCartValueGST.toStringAsFixed(2)}",true),
                  if (dataController.totalCartValueGST > 0.0)
                    const SizedBox(height: 5),

                  // Platform fees
                  buildBillDetailComp(
                    Icons.design_services,
                    "Platform Fees",
                    "",
                    "$currencySymbol${pf.toStringAsFixed(2)}",false,
                  ),
                  const SizedBox(height: 5),
                  if (productDiscount <= 0) Divider(color: dividerColor),

                  // Product discount
                  if (couponDiscount > 0.0) buildTotalSaved(Icons.local_offer_rounded, "Coupon - (${offer[0]["couponCode"]})", "$currencySymbol$couponDiscount"),

                  // total discount
                  if (productDiscount > 0) buildTotalSaved(Icons.local_offer_rounded, "Total discount", "$currencySymbol$productDiscount"),
                  if (productDiscount > 0) const SizedBox(height: 5),
                  if (productDiscount > 0) Divider(color: dividerColor),
                  if (productDiscount > 0) const SizedBox(height: 5),

                  // Grand Total
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text: billGrandTotal,
                        fontsize: bodyLarge,
                        fontWeight: semiBold,
                        letterspacing: 1,
                      ),
                      TextWidget(
                        text: dataController.totalCartValue > ta
                            ? "$currencySymbol$grandTotalWithOutDelivery"
                            : "$currencySymbol$grandTotalWithDelivery",
                        fontsize: bodyMedium,
                        fontWeight: bold,
                      )
                    ],
                  ),
                ],
              )),
        );
      },
    );
  }

  // filter Icon
  Widget buildFilterIcon(selectedIndex) {
    return AnimatedContainer(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
      duration: const Duration(milliseconds: 900),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: selectedIndex != -1 ? bgColor1 : priBg,
        border: Border.all(color: Colors.black12),
      ),
      child: Icon(
        Icons.delivery_dining_rounded,
        color: selectedIndex != -1 ? priBg : secText,
      ),
    );
  }


  // Build Bill Detail without address
  Widget buildBillDetailWithoutAddress(dataController) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            text: billHeading,
            fontsize: bodyLarge,
            fontWeight: semiBold,
            letterspacing: 1,
          ),
          if (dataController.calculateSavings() != 0.0)
            const SizedBox(height: 5),
          if (dataController.calculateSavings() != 0.0)
            buildBillDetailComp(currencySymbol, "MRP", "",
                "$currencySymbol${dataController.calculateMrp().toString()}",true),
          if (dataController.calculateSavings() != 0.0)
            const SizedBox(height: 5),
          if (dataController.calculateSavings() != 0.0)
            buildTotalSaved(Icons.local_offer_rounded, "Product discount",
                "$currencySymbol${dataController.calculateSavings().toString()}"),
          const SizedBox(height: 5),
          buildBillDetailComp(currencySymbol, "Item total", "",
              "$currencySymbol${dataController.totalCartValue}",true),
          const SizedBox(height: 5),
        ],
      ),
    );
  }

  // build total saved
  Widget buildTotalSaved(icon, text1, text2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: const Color(0xff363636),
            ),
            const SizedBox(
              width: 5,
            ),
            TextWidget(
              letterspacing: 1,
              text: text1,
              fontsize: bodySmall,
              fontWeight: normal,
              color: Colors.blue,
            ),
          ],
        ),
        TextWidget(
          text: '\u2212$text2',
          fontsize: bodyMedium,
          fontWeight: normal,
          color: Colors.blue,
        )
      ],
    );
  }

  // generic widget Build Bill Detail Comp
  Widget buildBillDetailComp(currencyIcon, text1, text2, text3,isCheck) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            isCheck ?  TextWidget(text:currencyIcon,fontsize: 16,) : Icon(currencyIcon,size: 16,color: const Color(0xff363636),),
            const SizedBox(
              width: 5,
            ),
            TextWidget(
              letterspacing: 1,
              text: text1,
              fontsize: bodySmall,
              fontWeight: light,
            ),
          ],
        ),
        Row(
          children: [
            TextWidget(
              text: text2,
              fontsize: bodyMedium,
              fontWeight: normal,
              textDecoration: TextDecoration.lineThrough,
            ),
            const SizedBox(
              width: 5,
            ),
            TextWidget(
              text: text3,
              fontsize: bodyMedium,
              fontWeight: normal,
            ),
          ],
        )
      ],
    );
  }

  Widget buildLoginButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: bgColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextWidget(
              text: "Sign in",
              color: priBg,
              fontsize: bodyLarge,
              fontWeight: semiBold,
            ),
            const SizedBox(width: 5),
            Icon(
              Icons.login_rounded,
              color: priBg,
              size: 25,
            ),
          ],
        ),
      ),
    );
  }

  // Build Add Address Button
  Widget buildAddAddressButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: bgColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextWidget(
              text: "Add Address",
              color: priBg,
              fontsize: bodyLarge,
              fontWeight: semiBold,
            ),
            const SizedBox(width: 5),
            Icon(
              CupertinoIcons.add_circled,
              color: priBg,
              size: 25,
            ),
          ],
        ),
      ),
    );
  }
}