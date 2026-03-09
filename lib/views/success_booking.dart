import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/views/bottom_bar.dart';

class SuccessBooking extends StatefulWidget {
  final String spaName;
  // final int guests;
  final String totalPaid;
  // final DateTime dateTime;
  const SuccessBooking(
      {super.key,
        required this.spaName,
        // required this.dateTime,
        // required this.guests,
        required this.totalPaid,
        });

  @override
  State<SuccessBooking> createState() => _SuccessBookingState();
}

class _SuccessBookingState extends State<SuccessBooking> {
  DateTime now = DateTime.now();
   final df = DateFormat('EEE, d MMM yyyy • hh:mm a');
   
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const SizedBox.shrink()),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 96),
              const SizedBox(height: 16),
              const Text('Booking Confirmed!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(widget.spaName,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(df.format(now),
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w400, color: Colors.grey)),
              const SizedBox(height: 6),
              // Text('Guests: $guests'),
              const SizedBox(height: 16),
              Chip(label: Text('Paid ₹${widget.totalPaid.split('.').first}')),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: pri,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14))),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const BottomBar()),
                          (Route<dynamic> route) => false,
                    );
                  },
                  child: const Text('Done',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w700)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}