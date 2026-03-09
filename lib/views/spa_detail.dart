import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/dummyData/dummydata.dart';
import 'package:spaclubapp/main.dart';
import 'package:spaclubapp/modals/service_modal.dart';
import 'package:spaclubapp/modals/spaa_modal.dart';
import 'package:spaclubapp/services/api_call.dart';
import 'package:spaclubapp/services/url_method.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/alerts.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/utils/toast.dart';
import 'package:spaclubapp/views/spa_booking.dart';
import 'package:spaclubapp/widgets/text.dart';

class SpaDetail extends StatefulWidget {
  final int id;
  final int spaId;
  final String image;
  final String title;
  final String? subTitle;
  final String? price;

  const SpaDetail({
    super.key,
    required this.id,
    required this.image,
    required this.spaId,
    required this.title,
    this.subTitle,
    this.price,
  });

  @override
  State<SpaDetail> createState() => _SpaDetailState();
}

class _SpaDetailState extends State<SpaDetail> {
  bool loader = true;

  List<String> availableTimes = [];

  List<String> addService = [];
  late List<bool> isBooked ;
  int selectedIndex = -1;

  List<String> durationList = [
    '1 hour',
    '2 hour',
    '3 hour',
    '4 hour',
  ];

  List<SpaaModal> spaDetail = [];
  List<ServiceModal> serviceList = [];

  // DateTime? selectedDate;
  String? selectedStartTime;
  String? selectedEndTime;
  String? selectedDuration;
  int? selectedProfessionalIndex;

  // late ScrollController _scrollController;

  DateTime selectedDate = DateTime.now();
  String selectedTime = '';

  @override
  void initState() {
    super.initState();
    print("id  -> ${widget.id}");
    print("spa id  -> ${widget.spaId}");
    responseSpaServices();
    // _scrollController = ScrollController();
  }

  @override
  void dispose() {
    // _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        extendBodyBehindAppBar: true,
        appBar: appBar(),
        bottomNavigationBar: buildBookBttn(),
        body: loader
            ? LoadersUtils().buildHexagonDotsLoader()
            : SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: h * 0.27,
                    ),
                    buildContentSection(),
                  ],
                ),
              ));
  }

  PreferredSize appBar() {
    return PreferredSize(
      preferredSize: Size.fromHeight(h * 0.20),
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: priBg,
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
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20)),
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
              right: 16,
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.tealAccent.withOpacity(0.50),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber),
                    SizedBox(width: 4),
                    TextWidget(
                        text: "4.8",
                        fontsize: bodyMedium,
                        fontWeight: bold,
                        color: priBg),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildContentSection() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Spa Name and Rating
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "${spaDetail[0].category}",
                  style: const TextStyle(
                    fontSize: titleLarge,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.purple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "₹${spaDetail[0].price}",
                  style: const TextStyle(
                    color: Colors.purple,
                    fontSize: bodyLarge,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.access_time,
                size: 20,
                color: Colors.grey,
              ),
              SizedBox(width: 5),
              Expanded(
                child: Text(
                  "10 am - 6 pm",
                  style: TextStyle(fontSize: bodyMedium),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.location_on, color: Colors.grey),
              SizedBox(width: 5),
              Expanded(
                child: Text(
                  "${spaDetail[0].location}",
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),
          buildProfessionalField(),

          buildServicesSection(),
          // Description
          const Text(
            "About the service",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          Text(
            "Welcome the the spa",
            style: TextStyle(color: Colors.black54, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget buildBookBttn() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: pri,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () {
            if(selectedIndex == -1){
              Toast().infoToastMessage(context, "Please select at least one service");
            }
            else{
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SpaBooking(
                      spaId: widget.spaId,
                      serviceId:serviceList[selectedIndex].id!,
                      image: widget.image,
                      title: addService[0].toString(),
                      subTitle: widget.subTitle,
                      price: widget.price,
                      spaDetail: spaDetail,
                      serviceList: serviceList,
                    ),
                  ));
            }
          },
          child: TextWidget(
            text: "Book Now",
            fontsize: bodyLarge,
            fontWeight: bold,
            color: priBg,
          ),
        ),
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

  Widget buildServicesSection(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          text: "Spa Services",
          fontsize: bodyLarge+1,
          fontWeight: bold,
        ),
        SizedBox(height: 20,),
        // List of Services
        ListView.builder(
          padding: EdgeInsets.all(5),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: serviceList.length,
          itemBuilder: (context, index) {
            return Column(
              children: [
                ListTile(
                  leading : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(imageUrl:
                      serviceList[index].image!,
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: TextWidget(
                    text: "${serviceList[index].title }",
                    color: ter,
                    fontsize: bodyMedium,
                    fontWeight: bold,
                  ),
                  subtitle: TextWidget(text: "₹1200",fontsize: bodyMedium,fontWeight: bold,),
                  trailing: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selectedIndex == index) {
                          selectedIndex = -1; // unselect if same tapped
                        } else {
                          selectedIndex = index; // select new one
                        }
                      });

                      if (selectedIndex == -1) {
                        addService.clear();
                      } else {
                        addService = [serviceList[selectedIndex].title.toString()];
                      }
                    },
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) =>
                          ScaleTransition(scale: animation, child: child),
                      child: selectedIndex == index
                          ? const Icon(
                        Icons.check_circle,
                        key: ValueKey('check'),
                        color: Colors.purple,
                        size: 30,
                      )
                          : Container(
                        key: const ValueKey('book'),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        height: 30,
                        width: 60,
                        child: const Center(
                          child: Text(
                            "Book",
                            style: TextStyle(color: Colors.white),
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

  responseSpaServices() {
    Future yourFutureString = ApiCall().globalApiCall(
        context,
        '${UrlMethod().spaDetailUrl}/${widget.id}',
        UrlMethod().getMethod,
        null);
    yourFutureString.then((value) {
      dynamic futureString = value.stream.bytesToString();
      var status = value.statusCode;
      futureString.then((value) {
        dynamic jsonResponse = jsonDecode(value);
        var data = jsonResponse['records']['spa'];
        List<dynamic> list = [data];
        List<dynamic> serviceListData = jsonResponse['records']['related_spas'];
        logger.i("list data ->>$list");
        if (status == 200) {
          setState(() {
            spaDetail = list.isNotEmpty
                ? list.map((data) => SpaaModal.fromJson(data)).toList()
                : [];

            serviceList = serviceListData.isNotEmpty
                ? serviceListData
                    .map((data) => ServiceModal.fromJson(data))
                    .toList()
                : [];
            isBooked = List.generate(serviceList.length, (_) => false);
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
