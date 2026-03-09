// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:spaclubapp/constant.dart';
// import 'package:spaclubapp/dummyData/dummydata.dart';
// import 'package:spaclubapp/typography.dart';
// import 'package:spaclubapp/utils/alerts.dart';
// import 'package:spaclubapp/utils/button.dart';
// import 'package:spaclubapp/views/confirm.dart';
// import 'package:spaclubapp/widgets/text.dart';
//
// class SelectProfessionals extends StatefulWidget {
//   final String image;
//   final String title;
//
//   const SelectProfessionals(
//       {super.key, required this.image, required this.title});
//
//   @override
//   State<SelectProfessionals> createState() => _SelectProfessionalsState();
// }
//
// class _SelectProfessionalsState extends State<SelectProfessionals> {
//   DateTime selectedDate = DateTime.now();
//
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> times = [
//     "12:00 PM",
//     "3:15 PM",
//     "3:30 PM",
//     "3:45 PM",
//     "4:00 PM",
//   ];
//
//   String selectedTime = '';
//   int? selectedProfessionalIndex;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white.withOpacity(0.1),
//         surfaceTintColor: Colors.transparent,
//         title: TextWidget(text: ""),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(10.0),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               //professional List
//               buildProfessionalField(),
//               // date list
//               buildDateField(),
//               SizedBox(height: 20),
//
//               // Time slots
//               buildTimeField(),
//               SizedBox(height: 20),
//               Button().buildBttn(
//                 "Continue",
//                 pri,
//                 () {
//                   if (selectedDate != '' &&
//                       selectedTime.isNotEmpty &&
//                       selectedProfessionalIndex != null) {
//                     Navigator.of(context).push(MaterialPageRoute(
//                         builder: (context) => Confirm(
//                               image: widget.image,
//                               date: DateFormat('EEEE d MMMM')
//                                   .format(selectedDate),
//                               time: selectedTime,
//                               title: widget.title,
//                             )));
//                   } else {
//                     Alerts().infoAlert(
//                         context,
//                         "Please select Date , Time and professional",
//                         () => Navigator.pop(context));
//                   }
//                 },
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget buildProfessionalField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextWidget(
//           text: "Select Professionals",
//           fontsize: bodyLarge + 1,
//           fontWeight: bold,
//         ),
//         const SizedBox(height: 20),
//         SizedBox(
//           height: h / 5,
//           child: ListView.builder(
//             shrinkWrap: true,
//             scrollDirection: Axis.horizontal,
//             itemCount: teamMembers.length,
//             itemBuilder: (context, index) {
//               final bool isSelected = selectedProfessionalIndex == index;
//               final member = teamMembers[index];
//
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     selectedProfessionalIndex = index;
//                   });
//                 },
//                 child: Padding(
//                   padding: const EdgeInsets.only(right: 16.0),
//                   child: Column(
//                     children: [
//                       AnimatedContainer(
//                         duration: const Duration(milliseconds: 200),
//                         padding: const EdgeInsets.all(3),
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: isSelected ? pri : Colors.grey.shade300,
//                             width: isSelected ? 3 : 1,
//                           ),
//                           boxShadow: isSelected
//                               ? [
//                                   BoxShadow(
//                                     color: pri.withOpacity(0.3),
//                                     blurRadius: 8,
//                                     spreadRadius: 2,
//                                   )
//                                 ]
//                               : [],
//                         ),
//                         child: CircleAvatar(
//                           radius: 40,
//                           backgroundImage:
//                               CachedNetworkImageProvider("${member['image']}"),
//                         ),
//                       ),
//                       const SizedBox(height: 6),
//                       TextWidget(
//                         text: "${member['name']}",
//                         fontsize: bodyMedium,
//                         fontWeight: bold,
//                         color: isSelected ? pri : Colors.black,
//                       ),
//                       TextWidget(
//                         text: "${member['role']}",
//                         fontsize: bodySmall,
//                         color:
//                             isSelected ? pri.withOpacity(0.8) : Colors.black54,
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget buildDateField() {
//     return Column(
//       children: [
//         // Dropdown + Calendar icon
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             TextWidget(
//               text: "Select Date",
//               fontsize: bodyLarge,
//               fontWeight: bold,
//             ),
//             InkWell(
//               onTap: selectDate,
//               borderRadius: BorderRadius.circular(12),
//               child: Row(
//                 children: [
//                   Text(
//                     DateFormat("MMM yyyy").format(selectedDate),
//                     style: const TextStyle(fontWeight: FontWeight.w600),
//                   ),
//                   SizedBox(width: 5),
//                   Container(
//                     padding: const EdgeInsets.all(5),
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.grey.shade300),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.calendar_month_outlined,
//                         color: Colors.black),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 10),
//         SizedBox(
//           height: 90,
//           child: ListView.builder(
//             controller: _scrollController,
//             scrollDirection: Axis.horizontal,
//             itemCount: 365 * 10, // 10 years forward
//             itemBuilder: (context, index) {
//               final DateTime date = DateTime.now().add(Duration(days: index));
//               final bool isSelected = DateUtils.isSameDay(date, selectedDate);
//
//               return GestureDetector(
//                 onTap: () {
//                   setState(() => selectedDate = date);
//                 },
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 10),
//                   child: Column(
//                     children: [
//                       CircleAvatar(
//                         radius: 25,
//                         backgroundColor: isSelected ? pri : priBg,
//                         child: Center(
//                           child: Text(
//                             DateFormat("d").format(date),
//                             style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: isSelected ? Colors.white : Colors.black,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         DateFormat("E").format(date),
//                         style: TextStyle(
//                           color: isSelected ? Colors.black : Colors.black54,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget buildTimeField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextWidget(
//           text: "Select Time",
//           fontsize: bodyLarge,
//           fontWeight: bold,
//         ),
//         const SizedBox(height: 20),
//         ListView.builder(
//           shrinkWrap: true,
//           itemCount: times.length,
//           physics: const NeverScrollableScrollPhysics(),
//           itemBuilder: (context, index) {
//             final bool isSelected = selectedTime == times[index];
//
//             return GestureDetector(
//               onTap: () {
//                 setState(() {
//                   selectedTime = times[index];
//                 });
//               },
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 200),
//                 margin: const EdgeInsets.only(bottom: 12),
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//                 decoration: BoxDecoration(
//                     color: isSelected ? pri.withOpacity(0.5) : Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                     border: isSelected ? Border.all(color: pri) : null),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     TextWidget(
//                       text: times[index],
//                       fontsize: 16,
//                       fontWeight: FontWeight.w500,
//                       color: isSelected ? priBg : Colors.black,
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }
//
//   //Functions
//   Future<void> selectDate() async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: selectedDate,
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2035),
//       builder: (context, child) {
//         return Theme(
//           data: ThemeData.light().copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: Colors.deepPurple,
//               onPrimary: Colors.white,
//               onSurface: Colors.black,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );
//
//     if (picked != null) {
//       setState(() => selectedDate = picked);
//       // Auto-scroll near the selected date
//       final difference = picked.difference(DateTime.now()).inDays;
//       _scrollController.jumpTo(difference * 70.0);
//     }
//   }
// }
