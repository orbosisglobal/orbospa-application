import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/modals/booking_modal.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/views/booking_detail.dart';
import 'package:spaclubapp/widgets/text.dart';
import 'package:intl/intl.dart';

class BookingList extends StatefulWidget {
  const BookingList({super.key});

  @override
  State<BookingList> createState() => _BookingListState();
}

class _BookingListState extends State<BookingList> {
  // List to hold spa booking data from API
  // List<SpaBookingListModal> spaBookingList = [];
  List<BookingModel> spaBookingList = [];

  bool loader = false;

  @override
  void initState() {
    super.initState();
    // responseBookingList();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    spaBookingList = Provider.of<DataProvider>(context).booking;
    return PopScope(
      canPop: false,
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: priBg,
            title: const Text(
              'My Appointments',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            centerTitle: true,
            elevation: 0,
            foregroundColor: Colors.black87,
          ),
          body: loader ? LoadersUtils().buildHexagonDotsLoader() : buildBody()),
    );
  }

  Widget buildBody() {
    return spaBookingList.isEmpty ? buildEmpty() : buildBookingCard();
  }

  Widget buildBookingCard() {
    return ListView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.all(12),
      itemCount: spaBookingList.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => BookingDetailView(
                          spaId: spaBookingList[index].spaclubId,
                          id: spaBookingList[index].id,
                          date: formatDateOnly(
                              spaBookingList[index].bookingDate.toString()),
                          duration: spaBookingList[index].bookingTime,
                          price: spaBookingList[index].price.toString(),
                        )));
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with name and status
                  buildNameSec(index),
                  const SizedBox(height: 10),

                  // Booking details
                  buildBookingDetailSec(index),

                  if (spaBookingList[index].message != null)
                    const SizedBox(height: 10),

                  // Message
                  if (spaBookingList[index].message != null &&
                      spaBookingList[index].message != '')
                    const Text(
                      "Special Request:",
                      style: TextStyle(
                          fontWeight: FontWeight.w600, color: Colors.black87),
                    ),
                  if (spaBookingList[index].message != null &&
                      spaBookingList[index].message != '')
                    const SizedBox(height: 4),
                  if (spaBookingList[index].message != null &&
                      spaBookingList[index].message != '')
                    Text(
                      spaBookingList[index].message.toString(),
                      style: const TextStyle(color: Colors.black54),
                    ),

                  const SizedBox(height: 12),
                  // Price + Booking ID
                  buildPriceSec(index)
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildNameSec(index){
     return Row(
       mainAxisAlignment: MainAxisAlignment.spaceBetween,
       children: [
         Row(
           children: [
             CircleAvatar(
               radius: 20,
               backgroundColor: pri,
               child: Icon(Icons.spa, color: priBg),
             ),
             SizedBox(width: 10),
             TextWidget(
               text: spaBookingList[index].name ?? 'NA',
               fontsize: titleMedium,
               fontWeight: bold,
               maxline: 1,
               oflow: TextOverflow.ellipsis,
             ),
           ],
         ),
         //status
         Chip(
           label: Text(
             spaBookingList[index].paymentStatus.toString(),
             style: TextStyle(
               color: spaBookingList[index].paymentStatus ==
                   'completed'
                   ? Colors.green
                   : spaBookingList[index].paymentStatus ==
                   'pending'
                   ? Colors.orange
                   : Colors.red,
               fontWeight: FontWeight.w600,
             ),
           ),
           backgroundColor: spaBookingList[index].paymentStatus ==
               'completed'
               ? Colors.green.withOpacity(0.1)
               : spaBookingList[index].paymentStatus == 'pending'
               ? Colors.orange.withOpacity(0.1)
               : Colors.red.withOpacity(0.1),
         ),
       ],
     );
  }

  Widget buildBookingDetailSec(index){
    return Row(
      children: [
        const Icon(Icons.calendar_today,
            color: Colors.grey, size: 18),
        const SizedBox(width: 6),
        TextWidget(
          text: formatDateOnly(
              spaBookingList[index].bookingDate.toString()),
          fontsize: bodyMedium,
          fontWeight: semiBold,
        ),
        const SizedBox(width: 14),
        const Icon(Icons.access_time,
            color: Colors.grey, size: 18),
        const SizedBox(width: 4),
        TextWidget(
          text: spaBookingList[index].bookingTime ?? '',
          fontsize: bodyMedium,
          fontWeight: semiBold,
        ),
      ],
    );
  }

  Widget buildPriceSec(index){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Chip(
          backgroundColor:
          const Color(0xFF843d87).withOpacity(0.1),
          label: Text(
            "₹${spaBookingList[index].price.toString()} / session",
            style: const TextStyle(
              color: Color(0xFF843d87),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          "#${spaBookingList[index].id ?? '50'}",
          style: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget buildEmpty() {
    return Center(
      child: SizedBox(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calendar_month_outlined,
              size: 100,
              color: pri,
            ),
            TextWidget(
              text: "No bookings yet!",
              fontsize: bodyLarge,
            )
          ],
        ),
      ),
    );
  }

  //Functions

  // Format date string
  String formatDateOnly(String dateString) {
    DateTime date = DateTime.parse(dateString); // e.g. "2025-10-28"
    return DateFormat('EEE, d MMM yyyy').format(date);
  }

//Api calls

// Api call for booking list

// responseBookingList() {
//   Future yourFutureString = ApiCall().globalApiCall(
//       context, UrlMethod().dashboardUrl, UrlMethod().getMethod, null);
//   yourFutureString.then((value) {
//     dynamic futureString = value.stream.bytesToString();
//     var status = value.statusCode;
//     futureString.then((value) {
//       dynamic jsonResponse = jsonDecode(value);
//       List<dynamic> list = jsonResponse['records'];
//       if (status == 200) {
//         setState(() {
//           spaBookingList = list.isNotEmpty
//               ? list
//                   .map((data) => SpaBookingListModal.fromJson(data))
//                   .toList()
//               : [];
//           loader = false;
//         });
//       } else {
//         setState(() {
//           spaBookingList = [];
//           loader = false;
//         });
//       }
//     }).catchError((error) {
//       setState(() {
//         spaBookingList = [];
//         loader = false;
//       });
//     });
//   }).catchError((error) {
//     setState(() {
//       spaBookingList = [];
//       loader = false;
//     });
//   });
// }
}
