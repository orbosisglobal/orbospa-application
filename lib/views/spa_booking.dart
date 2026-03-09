import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/dummyData/dummydata.dart';
import 'package:spaclubapp/main.dart';
import 'package:spaclubapp/modals/service_modal.dart';
import 'package:spaclubapp/modals/spa_booking_list_modal.dart';
import 'package:spaclubapp/modals/spaa_modal.dart';
import 'package:spaclubapp/services/api_call.dart';
import 'package:spaclubapp/services/url_method.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/utils/toast.dart';
import 'package:spaclubapp/views/confirm.dart';
import 'package:spaclubapp/widgets/text.dart';

class SpaBooking extends StatefulWidget {
  final int spaId;
  final int serviceId;
  final String image;
  final String title;
  final String? subTitle;
  final String? price;
  // final String? duration;
  final List<SpaaModal> spaDetail;
  final List<ServiceModal> serviceList;

  const SpaBooking(
      {super.key,
      required this.spaId,
      required this.serviceId,
      required this.image,
      required this.title,
      this.subTitle,
      this.price,
      required this.spaDetail,
      required this.serviceList
      // this.duration
      });

  @override
  State<SpaBooking> createState() => _SpaBookingState();
}

class _SpaBookingState extends State<SpaBooking> {
  TextEditingController notesController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileNumController = TextEditingController();

  List<String> availableSlotes = [];
  List<String> availableTimes = [];
  List<SpaaModal> spaDetail = [];
  List<String> allTimes = [];
  List<String> addService = [];
  bool loader = true;
  bool enabled = false;
  int? selectedProfessionalIndex;
  int value = 1;
  late List<bool> isBooked ;

  DateTime selectedDate = DateTime.now();
  // current time
  String currentTime = TimeOfDay.now().format(navigatorKey.currentContext!);
  String selectedTime = '';

  List<int> durationList = [
    1,
    2,
    3,
    4,
  ];
  int? selectedDuration;

  final formKey = GlobalKey<FormState>();
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    // responseSpaServices();
     isBooked = List.generate(widget.serviceList.length, (_) => false);
    // date controller
    _scrollController = ScrollController();
    responseSpaServices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          iconTheme: IconThemeData(color: priBg),
          surfaceTintColor: Colors.transparent,
          backgroundColor: pri,
          title: TextWidget(
            text: widget.title,
            fontsize: bodyLarge + 2,
            fontWeight: bold,
            color: priBg,
          )),
      bottomNavigationBar: buildCheckOutBttn(),
      body: loader ? LoadersUtils().buildHexagonDotsLoader() : body(),
    );
  }

  PreferredSize appBar() {
    return PreferredSize(
      preferredSize: Size.fromHeight(h * 0.20),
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
              child: CachedNetworkImage(
                imageUrl: widget.image,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => const Icon(Icons.error),
                placeholder: (context, url) =>
                    Center(child: CircularProgressIndicator()),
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
                  icon: const Icon(Icons.arrow_back, color: Colors.deepPurple),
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
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCheckOutBttn(){
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "₹${widget.price}",
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          buildContinueBttn(),
        ],
      ),
    );
  }

  Widget body() {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildDateField(),
              const SizedBox(height: 10),

              const Text('Select Slot'),
              const SizedBox(height: 10),
              // Time selection widget
              buildTimeField1(),
              const SizedBox(height: 20),

              // Service
              // buildServicesSection(),
              // const SizedBox(height: 10),

              const Text('Select Duration'),
              const SizedBox(height: 10),
              buildDurationField(),
              const SizedBox(height: 20),

              const Text('Enter Name'),
              const SizedBox(height: 10),
              buildNameField(),
              const SizedBox(height: 20),

              const Text('Enter Email'),
              const SizedBox(height: 10),
              buildEmailField(),
              const SizedBox(height: 20),

              const Text('Enter Mobile Number'),
              const SizedBox(height: 10),
              buildMobileField(),
              const SizedBox(height: 20),

              const Text('Notes (optional)'),
              const SizedBox(height: 10),
              notesField(),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildServicesSection(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          text: "Services",
          fontsize: bodyLarge+1,
          fontWeight: bold,
        ),
        // List of Services
        ListView.builder(
          padding: EdgeInsets.all(5),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.serviceList.length,
          itemBuilder: (context, index) {
            return Column(
              children: [
                ListTile(
                  leading : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      widget.serviceList[index].image!,
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: TextWidget(
                    text: "${widget.serviceList[index].title }",
                    color: ter,
                    fontsize: bodyMedium,
                    fontWeight: bold,
                  ),
                  subtitle: TextWidget(text: "₹1200",fontsize: bodyMedium,fontWeight: bold,),
                  trailing: GestureDetector(
                    onTap: () {
                      setState(() {
                        isBooked[index] = !isBooked[index];
                      });
                    isBooked[index] ? addService.add(widget.serviceList[index].title.toString()) : addService.remove(widget.serviceList[index].title.toString()) ;
                    },
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) =>
                          ScaleTransition(scale: animation, child: child),
                      child: isBooked[index]
                          ? const Icon(Icons.check_circle, key: ValueKey('check'), color: Colors.purple, size: 30)
                          : Container(
                        key: const ValueKey('book'),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        height: 30,
                        width: 60,
                        child: Center(
                          child: TextWidget(
                            text: "Book",
                            color: priBg,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                  Divider()
              ],
            );
          },
        ),
      ],
    );
  }

  Widget buildDurationField() {
    return DropdownButtonFormField<int>(
      value: selectedDuration,
      validator: (value) => value == null ? 'Please select a duration' : null,
      decoration: InputDecoration(
        hintText: "Select Duration",
        hintStyle: TextStyle(fontSize: bodyMedium),
        prefixIcon: Icon(Icons.timer, size: 18, color: pri),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        filled: true,
        fillColor: priBg,
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: pri),
            borderRadius: BorderRadius.circular(14)),
      ),
      items: durationList.map((int duration) {
        return DropdownMenuItem<int>(
          value: duration,
          child:
              Text(duration.toString() + ' hour' + (duration > 1 ? 's' : '')),
        );
      }).toList(),
      onChanged: (int? newValue) {
        setState(() {
          selectedDuration = newValue!;
        });
      },
    );
  }

  Widget buildTimeField() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: availableTimes.map((t) {
        final selected = selectedTime == t;
        return ChoiceChip(
          label: Text(t),
          selected: selected,
          onSelected: (_) => setState(() {
            selectedTime = t;
            enabled = true;
          }),
          selectedColor: pri.withOpacity(.15),
          labelStyle: TextStyle(
            color: selected ? pri : Colors.black87,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
          side: BorderSide(color: selected ? pri : Colors.grey.shade300),
          backgroundColor: Colors.grey.shade50,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        );
      }).toList(),
    );
  }

  Widget buildTimeField1() {
    return DropdownButtonFormField<String>(
      value: selectedTime.isNotEmpty ? selectedTime : null,
      decoration: InputDecoration(
        hintText: "Select Time",
        hintStyle: TextStyle(fontSize: bodyMedium),
        prefixIcon: Icon(Icons.access_time, size: 18, color: pri),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        filled: true,
        fillColor: priBg,
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: pri),
            borderRadius: BorderRadius.circular(14)),
      ),
      items: availableTimes.map((time) {
        return DropdownMenuItem<String>(
          value: time,
          child: TextWidget(
            text: time,
            fontsize: bodyMedium,
            fontWeight: normal,
          ),
        );
      }).toList(),
      onChanged: (val) {
        setState(() {
          selectedTime = val!;
        });
      },
    );
  }

  Widget notesField() {
    return TextField(
      controller: notesController,
      maxLines: 3,
      textInputAction: TextInputAction.done,
      onSubmitted: (value) {
        FocusScope.of(context).unfocus();
      },
      decoration: InputDecoration(
        hintText: 'Any preferences or allergies? (optional)',
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.black12)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: pri)),
      ),
    );
  }

  Widget buildDateField() {
    return Column(
      children: [
        // Dropdown + Calendar icon
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(
              text: "Select Date",
              fontsize: bodyMedium,
            ),
            InkWell(
              onTap: selectDate,
              borderRadius: BorderRadius.circular(12),
              child: Row(
                children: [
                  Text(
                    DateFormat("MMM yyyy").format(selectedDate),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(width: 5),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.calendar_month_outlined,
                        color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 90,
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: 365 * 10, // 10 years forward
            itemBuilder: (context, index) {
              final DateTime date = DateTime.now().add(Duration(days: index));
              final bool isSelected = DateUtils.isSameDay(date, selectedDate);

              return GestureDetector(
                onTap: () {
                  setState(() => selectedDate = date);
                  onDateChanged(date);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: isSelected ? pri : priBg,
                        child: Center(
                          child: Text(
                            DateFormat("d").format(date),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        DateFormat("E").format(date),
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget buildNameField() {
    return TextFormField(
      controller: nameController,
      keyboardType: TextInputType.name,
      validator: (value) {
        final String newValue = value!.trim();
        if (newValue.isEmpty) {
          return 'Please enter your full name';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: "Enter Full Name",
        hintStyle: TextStyle(fontSize: bodyMedium),
        prefixIcon: Icon(Icons.person, size: 18, color: pri),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        filled: true,
        fillColor: priBg,
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: pri),
            borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  Widget buildEmailField() {
    return TextFormField(
      controller: emailController,
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        final String newValue = value!.trim();
        if (newValue.isEmpty) {
          return 'Please enter your email';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: "Enter Email Address",
        hintStyle: TextStyle(fontSize: bodyMedium),
        prefixIcon: Icon(Icons.person, size: 18, color: pri),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        filled: true,
        fillColor: priBg,
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: pri),
            borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  Widget buildMobileField() {
    return TextFormField(
      controller: mobileNumController,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
      ],
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter mobile number';
        } else if (value.length < 10) {
          return 'Mobile number must be 10 digits';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: "Enter Mobile Number",
        hintStyle: TextStyle(fontSize: bodyMedium),
        prefixIcon: Icon(Icons.phone, size: 18, color: pri),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        filled: true,
        fillColor: priBg,
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: pri),
            borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  Widget buildProfessionalField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          text: "Our Professionals",
          fontsize: bodyLarge + 1,
          fontWeight: bold,
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: h / 5,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: teamMembers.length,
            itemBuilder: (context, index) {
              final member = teamMembers[index];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedProfessionalIndex = index;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundImage:
                              CachedNetworkImageProvider("${member['image']}"),
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextWidget(
                        text: "${member['name']}",
                        fontsize: bodyMedium,
                        fontWeight: bold,
                        color: Colors.black,
                      ),
                      TextWidget(
                        text: "${member['role']}",
                        fontsize: bodySmall,
                        color: Colors.black54,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget buildContinueBttn() {
    return InkWell(
      onTap: () {
        if (formKey.currentState!.validate()) {
          if (selectedTime != '' && selectedTime.isNotEmpty) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Confirm(
                           spaId: widget.spaId,
                          serviceId: widget.serviceId,
                          image: widget.image,
                          date: selectedDate,
                          time: selectedTime,
                          duration: selectedDuration!,
                          city: widget.spaDetail[0].city,
                          title: widget.title,
                          subTitle: widget.subTitle!,
                          price: widget.price,
                          message: notesController.text,
                          userName: nameController.text,
                          userEmail: emailController.text,
                          mobileNum: mobileNumController.text,
                        )));
          } else {
            Toast().errorToastMessage(context, "Please select date and time");
          }
        }
      },
      child: Container(
        height: 50,
        width: 200,
        decoration:
            BoxDecoration(color: pri, borderRadius: BorderRadius.circular(10)),
        child: Center(
            child: TextWidget(
          text: "Checkout",
          color: priBg,
          fontsize: bodyLarge,
          fontWeight: bold,
        )),
      ),
    );
  }

  Future<void> selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.deepPurple,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => selectedDate = picked);

      onDateChanged(picked);
      // Auto-scroll near the selected date
      final difference = picked.difference(DateTime.now()).inDays;
      _scrollController.jumpTo(difference * 70.0);
    }
  }

  void sortAvailableTimes() {
  availableTimes.sort((a, b) {
    final aParts = a.split(":");
    final bParts = b.split(":");

    final aHour = int.parse(aParts[0]);
    final aMin  = int.parse(aParts[1]);

    final bHour = int.parse(bParts[0]);
    final bMin  = int.parse(bParts[1]);

    if (aHour != bHour) {
      return aHour.compareTo(bHour); // sort by hour
    }
    return aMin.compareTo(bMin); // sort by minute
  });
}


  List<String> filterFutureTimes(List<String> times) {
    final now = DateTime.now();
    final formatter = DateFormat("HH:mm");

    return times.where((timeStr) {
      DateTime parsed = formatter.parse(timeStr);

      // use today's date + parsed time
      parsed = DateTime(
        now.year,
        now.month,
        now.day,
        parsed.hour,
        parsed.minute,
      );

      return parsed.isAfter(now);
    }).toList();
  }

  void onDateChanged(DateTime newDate) {
    setState(() {
      selectedDate = newDate;

      DateTime today = DateTime.now();

      bool isToday = newDate.year == today.year &&
          newDate.month == today.month &&
          newDate.day == today.day;

      if (isToday) {
        //  filter for today
        availableTimes = filterFutureTimes(availableSlotes!);
        sortAvailableTimes();
      } else {
        // future dates get full times
        availableTimes = List<String>.from(availableSlotes!);
        sortAvailableTimes();
      }

      selectedTime = ""; // reset dropdown selected value
    });
  }


  responseSpaServices() {
    Future yourFutureString = ApiCall().globalApiCall(
        context,
        '${UrlMethod().spaDetailUrl}/${widget.serviceId}',
        UrlMethod().getMethod,
        null);
    yourFutureString.then((value) {
      dynamic futureString = value.stream.bytesToString();
      var status = value.statusCode;
      futureString.then((value) {
        dynamic jsonResponse = jsonDecode(value);
        var data = jsonResponse['records']['spa'];
        List<dynamic> list = [data];
        logger.i("list data ->>$list");
        if (status == 200) {
          setState(() {
            spaDetail = list.isNotEmpty
                ? list.map((data) => SpaaModal.fromJson(data)).toList()
                : [];
            availableSlotes = spaDetail[0].multiTime!;
            if (availableSlotes != null) {
              availableTimes = filterFutureTimes(List<String>.from(spaDetail[0].multiTime!));
              sortAvailableTimes();
            }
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
