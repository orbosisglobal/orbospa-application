import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/plugins/shared_storage.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class AddAddressBottomSheet extends StatefulWidget {
  const AddAddressBottomSheet({super.key});

  @override
  State<AddAddressBottomSheet> createState() => _AddAddressBottomSheetState();
}

class _AddAddressBottomSheetState extends State<AddAddressBottomSheet> {
  bool isLoading = true;

  LatLng? selectedLatLng;
  String address = '';

  GoogleMapController? mapController;

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  /// STEP 1: Fetch current location
  Future<void> _initLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() => isLoading = false);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );

      selectedLatLng = LatLng(position.latitude, position.longitude);
      setState(() {
        latitude = position.latitude.toString();
        longitude = position.longitude.toString();
      });

      await _getAddressFromLatLng(selectedLatLng!);

      setState(() => isLoading = false);
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  /// STEP 2: Reverse geocode
  Future<void> _getAddressFromLatLng(LatLng latLng) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latLng.latitude, latLng.longitude);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;

        setState(() {
          address = "${place.street},${place.subLocality}, ${place.locality}, "
              "${place.administrativeArea}, ${place.postalCode}";
        });
      }
    } catch (_) {
      address = "Unable to fetch address";
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: w,
      height: h * 0.8,
      child: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Select Delivery Location",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  /// MAP
                  buildMapSection(),
                  SizedBox(height: 20),
                  ///  ADDRESS PREVIEW
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Icon(Icons.location_on_outlined),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          address,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  /// CONFIRM
                  buildConfirmBttn(),
                ],
              ),
            ),
    );
  }

  Widget buildConfirmBttn() {
    return InkWell(
      onTap: selectedLatLng == null
          ? null
          : () {
              setState(() {
                gAddress = address;
              });
              SharedPreferencePlugin().setAddress(address);
              Navigator.pop(context);
            },
      child: Container(
        height: 40,
        width: double.infinity,
        decoration:
            BoxDecoration(color: pri, borderRadius: BorderRadius.circular(10)),
        child: Center(
            child: TextWidget(
          text: "Confirm Location",
          color: priBg,
          fontsize: bodyMedium,
          fontWeight: bold,
        )),
      ),
    );
  }

  Widget buildMapSection(){
    return Expanded(
      child: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: selectedLatLng!,
          zoom: 16,
        ),

        // 🔥 REQUIRED
        gestureRecognizers: {
          Factory<OneSequenceGestureRecognizer>(
                () => EagerGestureRecognizer(),
          ),
        },

        zoomGesturesEnabled: true,
        scrollGesturesEnabled: true,
        rotateGesturesEnabled: true,
        tiltGesturesEnabled: true,

        myLocationEnabled: true,
        myLocationButtonEnabled: true,

        markers: {
          Marker(
            markerId: const MarkerId("marker"),
            position: selectedLatLng!,
            draggable: true,
            onDragEnd: (latLng) {
              selectedLatLng = latLng;
              _getAddressFromLatLng(latLng);
            },
          )
        },

        onTap: (latLng) {
          selectedLatLng = latLng;
          _getAddressFromLatLng(latLng);
        },
      ),
    );
  }
}
