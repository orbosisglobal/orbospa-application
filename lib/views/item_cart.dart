import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/components/cart_comp.dart';
import 'package:spaclubapp/components/item_cart_comp.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/modals/item_modal.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/global_fun.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/views/address.dart';
import 'package:spaclubapp/views/welcome.dart';
import 'package:spaclubapp/widgets/text.dart';

class ItemCart extends StatefulWidget {
  const ItemCart({super.key});

  @override
  State<ItemCart> createState() => _ItemCartState();
}

class _ItemCartState extends State<ItemCart> {
  List<ItemsModal> cartItems = [];
  List<dynamic> offer = [];
  String deliveryCharge = '10';
  String packagingCharge = '10';
  String amountThreshold = '1000';
  String platformFee = '5';
  String address = '';
  bool loader = false;

  @override
  void initState() {
    super.initState();
    if (gAddress != null) {
      setState(() {
        address = gAddress!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isCheck = Provider.of<DataProvider>(context).cartItems.isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: priBg),
        backgroundColor: pri,
        title: TextWidget(
          text: "Cart",
          fontsize: bodyLarge + 2,
          fontWeight: bold,
          color: priBg,
        ),
      ),
      body: buildBody(),
      floatingActionButton: isCheck
          ? Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15.0),
                    topRight: Radius.circular(15.0),
                  ),
                  color: Colors.white,
                  border: Border.all(width: 1, color: Colors.black12)),
              child: buildFloatingActionButton(),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget buildBody() {
    final dataController = Provider.of<DataProvider>(context);
    cartItems = dataController.cartItems;
    return cartItems.isEmpty
        ? GlobalFunctions().buildEmptyList(
            "Your cart is empty", "Looks like you haven’t added anything yet.",
            icon: Icons.remove_shopping_cart)
        : Padding(
            padding:
                const EdgeInsets.only(left: 8.0, top: 8, right: 8, bottom: 100),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  buildItemsList(dataController),
                  SizedBox(height: 20),
                  buildBillDetails(dataController),
                  SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: priBg,
                    ),
                    child: buildOtherDetails(
                      context,
                      deliveryCharge,
                      packagingCharge,
                      amountThreshold,
                      platformFee,
                    ),
                  ),
                  SizedBox(height: 20),
                  if (address.isNotEmpty)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: priBg,
                      ),
                      child: ListTile(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(20)),
                            ),
                            builder: (_) => const AddAddressBottomSheet(),
                          ).then(
                            (value) {
                              setState(() {
                                address = gAddress!;
                              });
                            },
                          );
                        },
                        minTileHeight: 20,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 5),
                        leading: Icon(
                          Icons.location_on_outlined,
                          color: secText,
                        ),
                        title: const TextWidget(
                          text: "Delivery at",
                          fontsize: bodyMedium,
                          fontWeight: medium,
                        ),
                        subtitle: TextWidget(text: address),
                        trailing:
                            const Icon(Icons.keyboard_arrow_right_rounded),
                      ),
                    ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          );
  }

  // Items list
  Widget buildItemsList(dataController) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.0),
        color: priBg,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              text: "Shipment of item",
              fontsize: bodyMedium,
              fontWeight: bold,
            ),
            SizedBox(height: 10),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: h/2, // adjust height as needed
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                        child: Row(
                          children: [
                            buildImageComp(dataController, index),
                            SizedBox(width: 20),
                            buildNameAndPrice(index)
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNameAndPrice(index) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            text: cartItems[index].title ?? "No Title",
            fontsize: bodyMedium,
            color: ter,
            oflow: TextOverflow.ellipsis,
            maxline: 1,
          ),
          SizedBox(height: 10),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget(
                text: "₹ ${cartItems[index].price}",
                fontsize: bodyMedium,
              ),
              buildCartBttn(index)
            ],
          ),
        ],
      ),
    );
  }

  // cart button
  Widget buildCartBttn(int index) {
    final dataProvider = Provider.of<DataProvider>(context, listen: true);

    int count = dataProvider.getCount(cartItems[index].id);

    return Container(
      width: 100,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(12),
            bottomRight: Radius.circular(12),
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8)),
        color: pri,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // REMOVE BUTTON
          InkWell(
              onTap: () {
                if (count > 0) {
                  dataProvider.removeProduct(cartItems[index]);
                }
              },
              child: Icon(Icons.remove, color: priBg, size: 22)),

          // DISPLAY COUNT
          TextWidget(
            text: count == 0 ? "Add" : count.toString(),
            fontsize: bodyLarge,
            fontWeight: bold,
            color: priBg,
          ),

          // ADD BUTTON
          InkWell(
              onTap: () {
                dataProvider.addProduct(cartItems[index]);
              },
              child: Icon(Icons.add, color: priBg, size: 22)),
        ],
      ),
    );
  }

  // Build Image View
  Widget buildImageComp(dataController, index) {
    return Container(
      height: 100,
      width: 90,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.black12,
            width: 1,
          )),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CachedNetworkImage(
          imageUrl: dataController.cartItems[index].image,
          placeholder: (context, url) =>
              LoadersUtils().buildHexagonDotsLoader(),
          errorWidget: (context, url, error) => const Icon(Icons.error),
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget buildBillDetails(dataController) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.0),
        color: priBg,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              text: "Bill Details",
              fontsize: bodyMedium,
              fontWeight: bold,
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    TextWidget(
                      text: "₹",
                      fontsize: bodyLarge,
                    ),
                    SizedBox(width: 5),
                    TextWidget(
                      text: "Item Total",
                      fontsize: bodySmall,
                    ),
                  ],
                ),
                TextWidget(text: "₹${dataController.totalCartValue}")
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget buildOtherDetails(
      context, deliveryCharge, handlingCharge, thresholdAmount, platformFee) {
    var dataController = Provider.of<DataProvider>(context, listen: false);
    var dc = double.parse(deliveryCharge.toString());
    var ta = double.parse(thresholdAmount.toString());
    var productDiscount = dataController.totalCartValue > ta
        ? dataController.calculateSavings() + dc
        : dataController.calculateSavings();

    var couponDiscount = 0.0;

    if (offer.isNotEmpty) {
      couponDiscount = dataController.getSavedPrice(offer[0]);
      productDiscount = productDiscount + couponDiscount;
    }

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: [
        if (dataController.totalCartValue < double.parse(thresholdAmount))
          CartComp().buildNoteForFreeDelivery(dataController, thresholdAmount),
        if (dataController.totalCartValue < double.parse(thresholdAmount))
          const Divider(color: Colors.black12),

        // saved
        if (couponDiscount > 0.0 ||
            dataController.calculateSavings() > 0.0 ||
            dataController.totalCartValue > ta)
          ListTile(
            minTileHeight: 20,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            leading: Image.asset(
              'assets/images/celebration.gif',
              height: 50,
              width: 50,
            ),
            title: TextWidget(
              text: "You saved $currencySymbol$productDiscount on this order",
              fontsize: bodyMedium,
              fontWeight: semiBold,
              color: const Color(0xffEA7300),
            ),
          ),
        if (couponDiscount > 0.0 ||
            dataController.calculateSavings() > 0.0 ||
            dataController.totalCartValue > ta)
          const Divider(color: Colors.black12),

        // offers -------------
        buildOfferTile(),
        const Divider(color: Colors.black12),

        // total bill -----------------
        ListTile(
          onTap: () => CartComp().buildTotalBillDetails(context, deliveryCharge,
              handlingCharge, thresholdAmount, platformFee, offer),
          minTileHeight: 20,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          leading: Icon(
            Icons.description_outlined,
            color: secText,
          ),
          title: const TextWidget(
            text: "Total Bill",
            fontsize: bodyMedium,
            fontWeight: medium,
          ),
          trailing: const Icon(Icons.keyboard_arrow_right_rounded),
        ),
      ],
    );
  }

  // build note for free delivery
  Widget buildNoteForFreeDelivery(dataController, thresholdAmount) {
    var freeDelivery =
        double.parse(thresholdAmount) - dataController.totalCartValue;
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

  // build offer tile
  Widget buildOfferTile() {
    var dataController = Provider.of<DataProvider>(context, listen: false);
    return ListTile(
      onTap: () {
        // Navigator.of(context)
        //     .push(
        //   MaterialPageRoute(
        //     builder: (context) => ApplyOffer(
        //         shopId: widget.shopId,
        //         couponCode: offer.isNotEmpty ? offer[0]["couponCode"] : ""),
        //   ),
        // )
        //     .then((value) {
        //   setState(() {
        //     loader = true;
        //   });
        //   responseGetAddress();
        // });
      },
      minTileHeight: 20,
      contentPadding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      leading: Icon(
        Icons.local_offer_outlined,
        color: secText,
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            text: "Offers",
            fontsize: bodyMedium,
            fontWeight: medium,
          ),
          if (offer.isNotEmpty)
            InkWell(
              onTap: () {
                // Navigator.of(context)
                //     .push(
                //   MaterialPageRoute(
                //     builder: (context) => ApplyOffer(
                //       shopId: widget.shopId,
                //       couponCode:
                //       offer.isNotEmpty ? offer[0]["couponCode"] : "",
                //     ),
                //   ),
                // )
                //     .then((value) {
                //   setState(() {
                //     loader = true;
                //   });
                //   responseGetAddress();
                // });
              },
              child: const TextWidget(
                text: "View all coupons",
                fontsize: bodySmall,
                fontWeight: medium,
              ),
            ),
        ],
      ),
      trailing: offer.isNotEmpty
          ? IconButton(
              onPressed: () {
                // setState(() {
                //   loader = true;
                // });
                // responseRemoveOfferToCart();
              },
              icon: const Icon(Icons.remove_circle, color: Colors.red),
            )
          : Icon(Icons.keyboard_arrow_right_rounded, color: secText),
    );
  }

  Widget buildFloatingActionButton() {
    if (token == null || token == "") {
      return InkWell(
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (context) => const Welcome())),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: CartComp().buildLoginButton(),
        ),
      );
    } else if (address == '' || address.isEmpty) {
      return InkWell(
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (_) => const AddAddressBottomSheet(),
            ).then(
              (value) {
                setState(() {
                  address = gAddress!;
                });
              },
            );
          },
          child: CartComp().buildAddAddressButton());
    } else {
      return InkWell(
        onTap: () {
          showPaymentBottomSheet(
            context,
            deliveryCharge,
            packagingCharge,
            amountThreshold,
            platformFee,
          );
        },
        child: buildSelectPaymentButton(
          context,
          deliveryCharge,
          packagingCharge,
          amountThreshold,
          platformFee,
        ),
      );
    }
  }

  void showPaymentBottomSheet(
      BuildContext context,
      String deliveryCharge,
      String packagingCharge,
      String amountThreshold,
      String platformFee,
      ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return PaymentBottomSheet(
          productId: cartItems[0].id!,
          productCount:cartItems[0].count,
          deliveryCharge: deliveryCharge,
          packagingCharge: packagingCharge.toString(),
          amountThreshold: amountThreshold.toString(),
          platformFee: platformFee.toString(),
        );
      },
    );
  }


  Widget buildSelectPaymentButton(context,deliveryCharge,handlingCharge,thresholdAmount,platformFee,){
    var dataController = Provider.of<DataProvider>(context, listen: false);
    var dc = double.parse(deliveryCharge.toString());
    var hc = double.parse(handlingCharge.toString());
    var ta = double.parse(thresholdAmount.toString());
    var pf = double.parse(platformFee.toString());
    var totalWithoutDelivery = grandTotal + hc + pf; //  * 1.03
    var totalWithDelivery = grandTotal + hc + dc + pf; //  * 1.03
    var withOutDelivery = totalWithoutDelivery * 0.03;
    var withDelivery = totalWithDelivery * 0.03;

    withOutDelivery = (withOutDelivery * 100).toInt() / 100;
    withDelivery = (withDelivery * 100).toInt() / 100;

    var grandTotalWithOutDelivery =
        (totalWithoutDelivery + withOutDelivery).toStringAsFixed(2);
    var grandTotalWithDelivery =
        (totalWithDelivery + withDelivery).toStringAsFixed(2);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: pri,
        ),
        child: Center(
          child: TextWidget(
            text: "Place Order $currencySymbol$grandTotalWithDelivery",
            color: priBg,
            fontsize: bodyLarge,
            fontWeight: semiBold,
          ),
        ),
      ),
    );
  }
}
