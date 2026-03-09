import 'dart:convert';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/modals/booking_modal.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/services/api_call.dart';
import 'package:spaclubapp/services/url_method.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/toast.dart';
import 'package:spaclubapp/views/success_booking.dart';
import 'package:spaclubapp/widgets/text.dart';

class Confirm extends StatefulWidget {
  final int spaId;
  final int serviceId;
  final String image;
  final String time;
  final int? duration;
  final String? city;
  final DateTime date;
  final String title;
  final String subTitle;
  final String? price;
  final String? userName;
  final String? userEmail;
  final String? mobileNum;
  final String? message;

  const Confirm(
      {super.key,
      required this.spaId,
      required this.serviceId,
      required this.image,
      required this.date,
      required this.time,
      required this.duration,
      required this.city,
      required this.title,
      required this.subTitle,
      required this.price,
      this.userName,
      this.userEmail,
      this.mobileNum,
      this.message
      });

  @override
  State<Confirm> createState() => _ConfirmState();
}

class _ConfirmState extends State<Confirm> {

  bool isBooked = false ;

  @override
  void initState() {
    super.initState();
    print("line no 59 -> ${widget.spaId}");
    print("line no 59 -> ${widget.serviceId}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: priBg),
        title: TextWidget(text: "Booking Detail",fontsize: bodyLarge +2,fontWeight: bold,color: priBg,),
        backgroundColor: pri,
      ),
      bottomNavigationBar: buildCheckoutBttn(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Booking Details Card
            buildBookingDetailsCard(),
            // Payment Details Section
            buildPaymentDetailsCard(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSize appBar() {
    return PreferredSize(
      preferredSize: Size.fromHeight(h*0.20),
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: priBg,
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Stack(
          children: [
            SizedBox(
              height: 260,
              width: double.infinity,
              child: CachedNetworkImage(imageUrl: widget.image,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) =>
                const Icon(Icons.error),
                placeholder: (context, url) => Center(child: CircularProgressIndicator()),
              ),
            ),
            Container(
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.5),
                    Colors.transparent,
                    Colors.black.withOpacity(0.6),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Positioned(
              top: 40,
              left: 16,
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.9),
                child: IconButton(
                  icon:
                  const Icon(Icons.arrow_back, color: Colors.deepPurple),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            Positioned(
              bottom: 30,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: w / 1.2,
                     child: TextWidget(
                          text: widget.subTitle,
                          fontsize: titleMedium,
                          fontWeight: normal,
                          color: Colors.white70,
                          maxline: 2,
                          oflow: TextOverflow.ellipsis,
                        ),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Booking Details Card
  Widget buildBookingDetailsCard(){
    return Card(
      color: priBg,
      elevation: 2,
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.event_available,size: 20,),
                SizedBox(width: 10),
                TextWidget(text: "Booking Details",fontsize: bodyLarge+2,fontWeight: bold,),
              ],
            ),
            SizedBox(height: 10,),
            Divider(),
            Column(
              children: [
                detailRow(Icons.spa_outlined, "Service", widget.title),
                Divider(),
                detailRow(Icons.calendar_today,"Date", DateFormat('EEE, d MMM yyyy').format(widget.date)),
                Divider(),
                detailRow(Icons.watch_later_outlined,"Time Slot", widget.time),
                Divider(),
                detailRow(Icons.timer_sharp,"Duration", widget.duration != null ? '${widget.duration} hour${widget.duration! > 1 ? 's' : ''}' : "NA"),
                Divider(),
                detailRow(Icons.location_on_outlined,"City", widget.city ?? "NA"),
              ],
            )
          ],
        ),
      ),
    );
  }
  
  // Payment Details Card
  Widget buildPaymentDetailsCard(){
    return Card(
      color: priBg,
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.receipt_long,size: 20,),
                SizedBox(width: 10),
                TextWidget(text: "Payment Summary",fontsize: bodyLarge+2,fontWeight: bold,),
              ],
            ),
            SizedBox(height: 10,),
            Divider(),
            Column(
              children: [
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(text: "Service Price",fontsize: bodyMedium,fontWeight: bold,),
                    TextWidget(text: widget.price)
                  ],
                ),
                SizedBox(height: 10),
                Divider(),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(text: "Total Ammount",fontsize: bodyLarge,fontWeight: bold),
                    TextWidget(text: widget.price,fontsize: bodyLarge,fontWeight: bold,)
                  ],
                ),
                SizedBox(height: 10),

              ],
            )
          ],
        ),
      ),
    );
  }


  Widget buildPaymentMethodTile() {
    return ListTile(
        title: buildCheckoutBttn(),
        trailing: TextWidget(
          text: "₹ ${widget.price?.split('.').first}",
          fontsize: bodyLarge,
          fontWeight: bold,
        ),
    );
  }

  Widget buildCheckoutBttn() {
    return InkWell(
      onTap: () {
        responseAddBooking();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,),
        child: Container(
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
              color:isBooked ? pri : Colors.black, borderRadius: BorderRadius.circular(10)),
          child: Center(
              child: TextWidget(
            text: "Book Now",
            fontsize: bodyMedium,
            fontWeight: bold,
            color: priBg,
          )),
        ),
      ),
    );
  }

  Widget buildTimeDateSection() {
    return Container(
      padding:  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      decoration: BoxDecoration(
        color: priBg,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.spa_outlined),
                  SizedBox(width: 10),
                  TextWidget(text: widget.title,fontsize: bodyLarge,fontWeight: bold,),
                ],
              ),
              TextWidget(text: "₹ ${widget.price?.split('.').first}",fontsize: bodyLarge,fontWeight: bold,),
            ],
          ),
          SizedBox(height: 10),
          Divider(),
          SizedBox(height: 20),
          Column(
            children: [
              Row(
                children: [
                  Icon(Icons.calendar_month),
                  SizedBox(width: 10),
                  TextWidget(text: DateFormat('EEEE d MMMM').format(widget.date)),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.access_time_rounded),
                  SizedBox(width: 10),
                  TextWidget(text:formatToAmPm(widget.time)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildDataTiles() {
    var serviceList = Provider.of<DataProvider>(context).servicesList;
    return SizedBox(
      height: h / 3,
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: serviceList.length,
          itemBuilder: (context, index) {
            return Column(
              children: [
                ListTile(
                  title: TextWidget(
                    text: "${serviceList[index].title}",
                    fontsize: bodyMedium,
                    fontWeight: bold,
                  ),
                  subtitle: TextWidget(
                    text: "2hr . 2 Service with Zai",
                    fontsize: bodySmall,
                    fontWeight: medium,
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextWidget(
                        text: "${serviceList[index].offerPrice}",
                        fontsize: bodySmall,
                        fontWeight: bold,
                      ),
                      TextWidget(
                        text: "${serviceList[index].price}",
                        fontsize: bodySmall - 1,
                        fontWeight: bold,
                        color: secText,
                        textDecoration: TextDecoration.lineThrough,
                      ),
                    ],
                  ),
                ),
                Divider(),
              ],
            );
          }),
    );
  }

  // 🧾 Row for Details
  Widget detailRow(IconData icon,String label, String value,) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon,size: 18,color: pri),
              const SizedBox(width: 10),
              TextWidget(text: label,fontsize: bodyMedium, color: ter,fontWeight: bold),
            ],
          ),
          TextWidget(text: value,
            fontsize: bodyMedium,
            fontWeight: medium,
            color: ter,
          ),
        ],
      ),
    );
  }


  // Functions

  String formatToAmPm(String timeString) {
      // Parse time string (supports "HH:mm" or "H:mm")
      DateFormat inputFormat = DateFormat("HH:mm");
      DateTime parsedTime = inputFormat.parse(timeString);

      // Format into "hh:mm a" (e.g., "02:30 PM")
      String formatted = DateFormat("hh:mm a").format(parsedTime);
      return formatted;

  }



  //Api call
  responseAddBooking() {
    Future yourFutureString = ApiCall().globalApiCall(
        context, UrlMethod().addBookingUrl, UrlMethod().postMethod, {
      "user_id": userId,
      "spa_id": widget.spaId,
      "services_id": widget.serviceId,
      "name": widget.userName!,
      "email": widget.userEmail,
      "phone": widget.mobileNum!,
      "booking_date": DateFormat('yyyy-MM-dd').format(widget.date),
      "booking_time": widget.time,
      "duration": widget.duration,
      "message": widget.message,
    });
    yourFutureString.then((value){
      dynamic futureString = value.stream.bytesToString();
      var status = value.statusCode;
      print("line no 458 --> $status");
      futureString.then((value){
        dynamic jsonResponse = jsonDecode(value);
        var data = jsonResponse["booking_details"];
        if (status == 201 || status == 200) {
          Toast().successToastMessage(context, "Booking Confirmed!");
            // save booking deatil in provider
        Provider.of<DataProvider>(context, listen: false).addBooking(
          BookingModel(
            userId: userId,
            spaclubId: widget.spaId,
            name: widget.userName,
            phone: widget.mobileNum,
            bookingDate: DateFormat('yyyy-MM-dd').format(widget.date),
            bookingTime: widget.time,
            price: data["price"],
            message: widget.message ?? '',
            paymentStatus: data["payment_status"],
            id: data["id"],
          ),
        );
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> SuccessBooking(spaName: widget.title,totalPaid: widget.price!,)));
        
        } else {
          Toast().errorToastMessage(context, jsonResponse["message"]);
        }
      }).catchError((error){
        Toast().errorToastMessage(context, "$error");
        // Navigator.pop(context);
      });
    }).catchError((error){
      Toast().errorToastMessage(context, "$error");
      // Navigator.pop(context);
    });
  }
}
