import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/main.dart';
import 'package:spaclubapp/modals/spa_booking_list_modal.dart';
import 'package:spaclubapp/services/api_call.dart';
import 'package:spaclubapp/services/url_method.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/widgets/text.dart';

class BookingDetailView extends StatefulWidget {
  final int? spaId;
  final int? id;
  final String? duration;
  final String? date;
  final String? price;

  BookingDetailView({super.key, this.spaId, this.id, this.duration, this.date, this.price});

  @override
  State<BookingDetailView> createState() => _BookingDetailViewState();
}

class _BookingDetailViewState extends State<BookingDetailView> {
  bool loader = true;
  List<SpaBookingListModal> spaDetail = [];

  

  @override
  void initState() {
    super.initState();
    responseSpaServices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: appBar(),
      body: loader
          ? LoadersUtils().buildHexagonDotsLoader()
          : Column(
              children: [
                // Header with image and gradient
                // Body section
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      buildBookingCard(),
                      const SizedBox(height: 12),
                      buildPaymentCard(),
                      const SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: Icon(Icons.edit_calendar_outlined,
                                  color: pri),
                              label: Text("Reschedule",
                                  style: TextStyle(color: pri)),
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                side: BorderSide(color: pri),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: Icon(
                                Icons.cancel_outlined,
                                color: priBg,
                              ),
                              label: TextWidget(
                                text: "Cancel Booking",
                                color: priBg,
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: pri,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  PreferredSizeWidget appBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(250),
      child: Stack(
        children: [
          if(!loader)
          Container(
            height: 250,
            width: double.infinity,
            child: CachedNetworkImage(imageUrl: spaDetail[0].image ?? '', fit: BoxFit.cover,
            errorWidget: (context, url, error) => Icon(Icons.image_not_supported, size: 50, color: priBg.withOpacity(0.5),),
            placeholder: (context, url) => Center(child: CircularProgressIndicator(color: pri,),),),
          ),
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.6),
                  Colors.black.withOpacity(0.2),
                  Colors.transparent
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: pri),
                      onPressed: () =>
                          Navigator.pop(navigatorKey.currentState!.context),
                    ),
                  ),
                  const Text(
                    "Booking Details",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                  const SizedBox(width: 48), // balance spacing
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.spa, color: pri, size: 35),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: w/1.5,
                  child: Text(spaDetail.isNotEmpty ? spaDetail[0].title ?? "NA" : 'Spa Service',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBookingCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle("Booking Information"),
            const SizedBox(height: 10),
            // infoTile(Icons.person_outline, "Therapist", spaDetail[0].title ?? 'NA'),
            infoTile(
                Icons.calendar_today_outlined, "Date", widget.date ?? 'NA'),
            infoTile(Icons.access_time, "Time", widget.duration ?? 'NA'),
          ],
        ),
      ),
    );
  }

  Widget buildPaymentCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle("Payment Summary"),
            const SizedBox(height: 10),
            infoTile(Icons.receipt_long_outlined, "Booking ID",
                '#${widget.id.toString()}'),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total Amount",
                    style:
                        TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                Text("₹${widget.price}",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget infoTile(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: pri, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 15),
                children: [
                  TextSpan(
                      text: "$title : ",
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: pri),
    );
  }

  // Api Call
  responseSpaServices() {
    Future yourFutureString = ApiCall().globalApiCall(
        context,
        '${UrlMethod().spaDetailUrl}/${widget.spaId}',
        UrlMethod().getMethod,
        null);
    yourFutureString.then((value) {
      dynamic futureString = value.stream.bytesToString();
      var status = value.statusCode;
      futureString.then((value) {
        dynamic jsonResponse = jsonDecode(value);
        var data = jsonResponse['records'];
        List<dynamic> list = [data];
        if (status == 200) {
          setState(() {
            spaDetail = list.isNotEmpty
                ? list
                    .map((data) => SpaBookingListModal.fromJson(data))
                    .toList()
                : [];
            loader = false;
          });
        } else {
          setState(() {
            spaDetail = [];
            loader = false;
          });
        }
      }).catchError((error) {
        setState(() {
          spaDetail = [];
          loader = false;
        });
      });
    }).catchError((error) {
      setState(() {
        spaDetail = [];
        loader = false;
      });
    });
  }
}
