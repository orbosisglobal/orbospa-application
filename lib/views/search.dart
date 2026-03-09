import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_platform_alert/flutter_platform_alert.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/modals/spa_booking_list_modal.dart';
import 'package:spaclubapp/modals/spaa_modal.dart';
import 'package:spaclubapp/services/api_call.dart';
import 'package:spaclubapp/services/url_method.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/views/spa_detail.dart';
import 'package:spaclubapp/widgets/text.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SimpleMapScreenState();
}

class _SimpleMapScreenState extends State<Search> {
  LatLng? _tappedLocation = const LatLng(24.5744762, 80.8414745);
  late GoogleMapController _googleMapController;
  late Marker _origin;
  LatLng? currentPosition;
  bool loader = true;

  final LatLng _center = const LatLng(22.7196, 75.8577); // Indore Example

  List<String> cities = ["Indore", "Satna", "Delhi", "Mumbai"];
  String selectedCity = "Indore";

  Map<String, LatLng> cityCoordinates = {
    "Satna": LatLng(24.6005, 80.8322),
    "Indore": LatLng(22.7196, 75.8577),
    "Delhi": LatLng(28.7041, 77.1025),
    "Mumbai": LatLng(19.0760, 72.8777),
  };

  List<SpaaModal> spaServicesList = [];

  Set<Marker> markers = {
    Marker(
      markerId: MarkerId('1'),
      position: LatLng(22.7196, 75.8577),
      infoWindow: InfoWindow(title: "Spa 1"),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet),
    ),
    Marker(
      markerId: MarkerId('2'),
      position: LatLng(28.7041, 77.1025), // Delhi
      infoWindow: InfoWindow(title: "Spa 2"),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet),
    ),
  };

  @override
  void initState() {
    super.initState();
    fetchUserLocation();
    Future.delayed(Duration(seconds: 1), () {
      responseGetSpaServices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Full screen Google Map
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _center,
              zoom: 12.5,
            ),
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            markers: markers,
            onMapCreated: (controller) {
              _googleMapController = controller;
            },
          ),
          // City Dropdown Floating on Map
          buildCityDropdown(),

          //Sliding Animated Bottom Panel
          DraggableScrollableSheet(
            initialChildSize: 0.30,
            minChildSize: 0.20,
            maxChildSize: 0.75,
            builder: (context, controller) {
              return Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    // Small Handle Bar
                    Container(
                      height: 4,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    // List scrolls inside panel
                    loader
                        ? Column(
                      children: [
                        SizedBox(height: h / 8),
                        LoadersUtils().buildHexagonDotsLoader(),
                      ],
                    )
                        : spaServicesList.isNotEmpty
                        ? Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        controller: controller,
                        itemCount: spaServicesList.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                              onTap: () {
                                Navigator.of(context)
                                    .push(MaterialPageRoute(
                                  builder: (context) => SpaDetail(
                                    image:
                                    spaServicesList[index].image!,
                                    spaId: spaServicesList[index].categoryId!,
                                    id: spaServicesList[index].id!,
                                    title:
                                    "${spaServicesList[index].title}",
                                    subTitle: spaServicesList[index]
                                        .subtitle,
                                    price:
                                    '${spaServicesList[index].price}',
                                  ),
                                ));
                              },
                              child: buildSpaCard(index));
                        },
                      ),
                    )
                        : Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.spa_outlined,
                              size: 80, color: Colors.grey),
                          SizedBox(height: 10),
                          TextWidget(
                            text: "No Spa Found",
                            fontsize: bodyLarge,
                            fontWeight: bold,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildCityDropdown() {
    return Positioned(
      top: 40,
      left: 10,
      child: Container(
        width: 150,
        height: 40,
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.grey),
          color: Colors.white,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedCity,
            isExpanded: true,
            icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey),
            padding: EdgeInsets.zero,
            items: cities.map((city) {
              return DropdownMenuItem(
                value: city,
                child: Row(
                  children: [
                    Icon(Icons.location_on_outlined,
                        color: Colors.grey, size: 18),
                    SizedBox(width: 6),
                    Text(city, style: TextStyle(fontSize: 14)),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedCity = value!;
              });

              // Animate map to selected city
              _googleMapController.animateCamera(
                CameraUpdate.newLatLngZoom(
                  cityCoordinates[selectedCity]!,
                  12.5,
                ),
              );
              responseSpaSearch();
            },
          ),
        ),
      ),
    );
  }

  Widget buildFilterButtons() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          filterChip("Sort"),
          filterChip("Max Price"),
          filterChip("Venue Type"),
        ],
      ),
    );
  }

  Widget buildSpaList() {
    return SizedBox(
      height: h / 4,
      child: ListView.builder(
        itemCount: spaServicesList.length,
        itemBuilder: (context, index) {
          return buildSpaCard(index);
        },
      ),
    );
  }

  // FILTER CHIP
  Widget filterChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text),
    );
  }

  // SPA CARD
  Widget buildSpaCard(index) {
    return Card(
      color: priBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        padding: EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 80,
              width: 80,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl: spaServicesList[index].image ?? "",
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  )),
            ),
            SizedBox(
              width: 10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: w / 2,
                      child: TextWidget(
                        text: "${spaServicesList[index].title}",
                        fontsize: bodyLarge,
                        fontWeight: bold,
                        maxline: 2,
                        oflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.yellow,
                        ),
                        TextWidget(text: "5.0"),
                        TextWidget(text: " | "),
                        TextWidget(text: "50km")
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                SizedBox(
                  width: w / 1.8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        text:
                        "₹${spaServicesList[index].price?.split('.').first}",
                        fontsize: bodyLarge,
                        fontWeight: bold,
                      ),
                      CircleAvatar(
                          backgroundColor: pri,
                          child: Icon(
                            Icons.add,
                            color: priBg,
                          ))
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> fetchUserLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      final result = await FlutterPlatformAlert.showAlert(
        windowTitle: "Location not detected",
        text:
        "We don't have access to location services. Please enable it in settings.",
        alertStyle: AlertButtonStyle.ok,
        iconStyle: IconStyle.information,
      );

      if (result == AlertButton.okButton) {
        await Geolocator.openLocationSettings();
      }
      Navigator.pop(context);
      // setState(() => loader = false);
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best);

    double lat = position.latitude;
    double lng = position.longitude;

    _tappedLocation = LatLng(lat, lng);
    _origin = Marker(
      markerId: const MarkerId('origin'),
      position: _tappedLocation!,
      infoWindow: const InfoWindow(title: 'Origin'),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
    );

    if (mounted) {
      setState(() {
        markers.add(_origin);
        loader = false;
      });
    }
  }

  responseGetSpaServices() {
    Future yourFutureString = ApiCall().globalApiCall(
        context, UrlMethod().dashboardUrl, UrlMethod().getMethod, null);
    yourFutureString.then((value) {
      dynamic futureString = value.stream.bytesToString();
      var status = value.statusCode;
      futureString.then((value) {
        dynamic jsonResponse = jsonDecode(value);
        List<dynamic> list = jsonResponse['records'];
        if (status == 200) {
          setState(() {
            spaServicesList = list.isNotEmpty
                ? list
                .map((data) => SpaaModal.fromJson(data))
                .toList()
                : [];
            loader = false;
          });
        } else {
          if (mounted) {
            setState(() {
              spaServicesList = [];
              loader = false;
            });
          }
        }
      }).catchError((error) {
        if (mounted) {
          setState(() {
            spaServicesList = [];
            loader = false;
          });
        }
      });
    }).catchError((error) {
      if (mounted) {
        setState(() {
          spaServicesList = [];
          loader = false;
        });
      }
    });
  }

  responseSpaSearch() {
    Future yourFutureString = ApiCall().globalApiCall(
        context, UrlMethod().spaSearchUrl, UrlMethod().postMethod, {
      "title": "",
      "subtitle": "",
      "description": "",
      "city": selectedCity,
    });
    yourFutureString.then((value) {
      dynamic futureString = value.stream.bytesToString();
      var status = value.statusCode;
      futureString.then((value) {
        dynamic jsonResponse = jsonDecode(value);
        List<dynamic> list = jsonResponse['records'];
        if (status == 200) {
          spaServicesList.clear();
          setState(() {
            spaServicesList = list.isNotEmpty
                ? list
                .map((data) => SpaaModal.fromJson(data))
                .toList()
                : [];
            loader = false;
          });
        } else {
          setState(() {
            spaServicesList = [];
            loader = false;
          });
        }
      }).catchError((error) {
        if (mounted) {
          setState(() {
            spaServicesList = [];
            loader = false;
          });
        }
      });
    }).catchError((error) {
      if (mounted) {
        setState(() {
          spaServicesList = [];
          loader = false;
        });
      }
    });
  }
}