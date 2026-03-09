import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/modals/booking_modal.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/global_fun.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/views/booking_detail.dart';
import 'package:spaclubapp/widgets/text.dart';
import 'package:intl/intl.dart';

class MyBooking extends StatefulWidget {
  const MyBooking({super.key});

  @override
  State<MyBooking> createState() => _MyBookingState();
}

class _MyBookingState extends State<MyBooking> {
  List<BookingModel> spaBookingList = [];
  bool loader = false;

  // Calendar state
  DateTime _focusedMonth = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  // Filter bookings by selected day
  List<BookingModel> get _filteredBookings {
    if (_selectedDay == null) return spaBookingList;
    return spaBookingList.where((b) {
      if (b.bookingDate == null) return false;
      final d = DateTime.parse(b.bookingDate.toString());
      return d.year == _selectedDay!.year &&
          d.month == _selectedDay!.month &&
          d.day == _selectedDay!.day;
    }).toList();
  }

  // Get all booked dates as Set<DateTime> (date only, no time)
  Set<DateTime> get _bookedDates {
    return spaBookingList
        .where((b) => b.bookingDate != null)
        .map((b) {
      final d = DateTime.parse(b.bookingDate.toString());
      return DateTime(d.year, d.month, d.day);
    })
        .toSet();
  }

  bool _isBooked(DateTime day) {
    return _bookedDates.contains(DateTime(day.year, day.month, day.day));
  }

  bool _isSelected(DateTime day) {
    return _selectedDay != null &&
        _selectedDay!.year == day.year &&
        _selectedDay!.month == day.month &&
        _selectedDay!.day == day.day;
  }

  bool _isToday(DateTime day) {
    final now = DateTime.now();
    return day.year == now.year && day.month == now.month && day.day == now.day;
  }



  @override
  Widget build(BuildContext context) {
    spaBookingList = Provider.of<DataProvider>(context).booking;
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: priBg),
        backgroundColor: pri,
        title: TextWidget(
          text: "My Bookings",
          color: priBg,
          fontsize: titleMedium + 2,
          fontWeight: bold,
        ),
      ),
      body: loader ? LoadersUtils().buildHexagonDotsLoader() : buildBody(),
    );
  }

  Widget buildBody() {
    return Column(
      children: [
        buildCalendar(),
        if (_selectedDay != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Bookings on ${DateFormat('d MMM yyyy').format(_selectedDay!)}",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                    fontSize: 14,
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() => _selectedDay = null),
                  child: Text(
                    "Show All",
                    style: TextStyle(
                      color: pri,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: _filteredBookings.isEmpty
              ? GlobalFunctions().buildEmptyList(
            _selectedDay != null
                ? "No Bookings on this date"
                : "No Bookings available",
            "Check back later",
            icon: Icons.calendar_month,
          )
              : buildBookingCard(_filteredBookings),
        ),
      ],
    );
  }

  Widget buildCalendar() {
    final firstDayOfMonth =
    DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final daysInMonth =
        DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0).day;
    // weekday: 1=Mon ... 7=Sun, we want Sun=0
    int startWeekday = firstDayOfMonth.weekday % 7; // Sun=0, Mon=1...

    final List<String> weekLabels = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];

    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity == null) return;
        if (details.primaryVelocity! < -300) {
          // Swipe Left → next month
          setState(() {
            _focusedMonth =
                DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
          });
        } else if (details.primaryVelocity! > 300) {
          // Swipe Right → previous month
          setState(() {
            _focusedMonth =
                DateTime(_focusedMonth.year, _focusedMonth.month - 1, 1);
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              // Month navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () => setState(() {
                      _focusedMonth = DateTime(
                          _focusedMonth.year, _focusedMonth.month - 1, 1);
                    }),
                    color: pri,
                  ),
                  Text(
                    DateFormat('MMMM yyyy').format(_focusedMonth),
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () => setState(() {
                      _focusedMonth = DateTime(
                          _focusedMonth.year, _focusedMonth.month + 1, 1);
                    }),
                    color: pri,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              // Weekday labels
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: weekLabels
                    .map((d) => SizedBox(
                  width: 36,
                  child: Center(
                    child: Text(
                      d,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[500],
                      ),
                    ),
                  ),
                ))
                    .toList(),
              ),
              const SizedBox(height: 6),
              // Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 0,
                  childAspectRatio: 1,
                ),
                itemCount: startWeekday + daysInMonth,
                itemBuilder: (context, i) {
                  if (i < startWeekday) return const SizedBox();
                  final day = DateTime(
                      _focusedMonth.year, _focusedMonth.month, i - startWeekday + 1);
                  final booked = _isBooked(day);
                  final selected = _isSelected(day);
                  final today = _isToday(day);

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (_selectedDay != null &&
                            _selectedDay!.year == day.year &&
                            _selectedDay!.month == day.month &&
                            _selectedDay!.day == day.day) {
                          _selectedDay = null; // deselect
                        } else {
                          _selectedDay = day;
                        }
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: selected
                            ? pri
                            : booked
                            ? pri.withOpacity(0.15)
                            : Colors.transparent,
                        shape: BoxShape.circle,
                        border: today && !selected
                            ? Border.all(color: pri, width: 1.5)
                            : null,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${day.day}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: booked || selected
                                    ? FontWeight.w700
                                    : FontWeight.normal,
                                color: selected
                                    ? Colors.white
                                    : booked
                                    ? pri
                                    : Colors.black87,
                              ),
                            ),
                            if (booked && !selected)
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: pri,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              // Legend
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: pri.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    "Booked",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey, width: 1.5),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    "Today",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBookingCard(List<BookingModel> list) {
    return ListView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.all(12),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => BookingDetailView(
                      spaId: list[index].spaclubId,
                      id: list[index].id,
                      date: formatDateOnly(
                          list[index].bookingDate.toString()),
                      duration: list[index].bookingTime,
                      price: list[index].price.toString(),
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
                  buildNameSec(list, index),
                  const SizedBox(height: 10),
                  buildBookingDetailSec(list, index),
                  if (list[index].message != null)
                    const SizedBox(height: 10),
                  if (list[index].message != null && list[index].message != '')
                    const Text(
                      "Special Request:",
                      style: TextStyle(
                          fontWeight: FontWeight.w600, color: Colors.black87),
                    ),
                  if (list[index].message != null && list[index].message != '')
                    const SizedBox(height: 4),
                  if (list[index].message != null && list[index].message != '')
                    Text(
                      list[index].message.toString(),
                      style: const TextStyle(color: Colors.black54),
                    ),
                  const SizedBox(height: 12),
                  buildPriceSec(list, index)
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildNameSec(List<BookingModel> list, int index) {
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
              text: list[index].name ?? 'NA',
              fontsize: titleMedium,
              fontWeight: bold,
              maxline: 1,
              oflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        Chip(
          label: Text(
            list[index].paymentStatus.toString(),
            style: TextStyle(
              color: list[index].paymentStatus == 'completed'
                  ? Colors.green
                  : list[index].paymentStatus == 'pending'
                  ? Colors.orange
                  : Colors.red,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: list[index].paymentStatus == 'completed'
              ? Colors.green.withOpacity(0.1)
              : list[index].paymentStatus == 'pending'
              ? Colors.orange.withOpacity(0.1)
              : Colors.red.withOpacity(0.1),
        ),
      ],
    );
  }

  Widget buildBookingDetailSec(List<BookingModel> list, int index) {
    return Row(
      children: [
        const Icon(Icons.calendar_today, color: Colors.grey, size: 18),
        const SizedBox(width: 6),
        TextWidget(
          text: formatDateOnly(list[index].bookingDate.toString()),
          fontsize: bodyMedium,
          fontWeight: semiBold,
        ),
        const SizedBox(width: 14),
        const Icon(Icons.access_time, color: Colors.grey, size: 18),
        const SizedBox(width: 4),
        TextWidget(
          text: list[index].bookingTime ?? '',
          fontsize: bodyMedium,
          fontWeight: semiBold,
        ),
      ],
    );
  }

  Widget buildPriceSec(List<BookingModel> list, int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Chip(
          backgroundColor: const Color(0xFF843d87).withOpacity(0.1),
          label: Text(
            "₹${list[index].price.toString()} / session",
            style: const TextStyle(
              color: Color(0xFF843d87),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          "#${list[index].id ?? '50'}",
          style: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  String formatDateOnly(String dateString) {
    DateTime date = DateTime.parse(dateString);
    return DateFormat('EEE, d MMM yyyy').format(date);
  }
}