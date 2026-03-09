import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/main.dart';
import 'package:spaclubapp/services/api_call.dart';
import 'package:spaclubapp/services/url_method.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/toast.dart';
import 'package:spaclubapp/views/order_success.dart';
import 'package:spaclubapp/widgets/text.dart';

class PaymentBottomSheet extends StatefulWidget {
  final int productId;
  final int productCount;
  final String deliveryCharge;
  final String packagingCharge;
  final String amountThreshold;
  final String platformFee;

  const PaymentBottomSheet({
    super.key,
    required this.productId,
    required this.productCount,
    required this.deliveryCharge,
    required this.packagingCharge,
    required this.amountThreshold,
    required this.platformFee,
  });

  @override
  State<PaymentBottomSheet> createState() => _PaymentBottomSheetState();
}

class _PaymentBottomSheetState extends State<PaymentBottomSheet> {
  String selectedPayment = '';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Payment Method',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          /// Razorpay
          RadioListTile<String>(
            value: 'razorpay',
            groupValue: selectedPayment,
            title: const Text('UPI / Card / NetBanking'),
            onChanged: (value) {
              setState(() {
                selectedPayment = value!;
              });
            },
          ),

          /// Cash on Delivery
          RadioListTile<String>(
            value: 'Cash',
            groupValue: selectedPayment,
            title: const Text('Cash on Delivery'),
            onChanged: (value) {
              setState(() {
                selectedPayment = value!;
              });
            },
          ),

          const SizedBox(height: 24),

          /// Pay Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                if(selectedPayment.isNotEmpty || selectedPayment != ""){
                  // responsePaymentApi();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderSuccessScreen(
                        orderId: "${widget.productId}",
                        paymentMethod: "$selectedPayment",
                        totalAmount: double.tryParse(widget.deliveryCharge),
                      ),
                    ),
                  );
                }
                else{
                 Toast().infoToastMessage(context, "Select payment option");
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: pri,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: TextWidget(text: "Pay Now",fontsize: bodyLarge,fontWeight: bold,color: priBg,)
            ),
          ),
        ],
      ),
    );
  }

  responsePaymentApi() {
    Future yourFutureString = ApiCall().globalApiCall(
        context, UrlMethod().spaSearchUrl, UrlMethod().postMethod, {
      "product_id": widget.productId,
      "quantity": widget.productCount,
      "name": "$userName",
      "phone": "6263948334",
      "address": "$gAddress",
      "payment_method": selectedPayment
    });
    yourFutureString.then((value) {
      dynamic futureString = value.stream.bytesToString();
      var status = value.statusCode;
      print("line no 743 $status");
      futureString.then((value) {
        dynamic jsonResponse = jsonDecode(value);
        List<dynamic> list = jsonResponse['records'];
        logger.i("line no 747 -> $list");
        if (status == 200) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => OrderSuccessScreen(
                orderId: "ORD12345",
                paymentMethod: "UPI",
                totalAmount: 1499,
              ),
            ),
          );
          Navigator.pop(context);
        logger.i("Success fully booking done");
        } else {
          setState(() {
            // spaServicesList = [];
            // loader = false;
          });
        }
      }).catchError((error) {
        if (mounted) {
          setState(() {
            // spaServicesList = [];
            // loader = false;
          });
        }
      });
    }).catchError((error) {
      if (mounted) {
        setState(() {
          // spaServicesList = [];
          // loader = false;
        });
      }
    });
  }
}
