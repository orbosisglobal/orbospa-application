import 'package:flutter/material.dart';
import 'package:flutter_platform_alert/flutter_platform_alert.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/plugins/shared_storage.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/toast.dart';
import 'package:spaclubapp/views/bottom_bar.dart';
import 'package:spaclubapp/views/coupons.dart';
import 'package:spaclubapp/views/help_support.dart';
import 'package:spaclubapp/views/mybooking.dart';
import 'package:spaclubapp/views/refer_earn.dart';
import 'package:spaclubapp/views/welcome.dart';
import 'package:spaclubapp/widgets/text.dart';


import 'update_profile.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  bool loader = false;
  // your information
  List<String> yourInfoListText = [
    "Wallet",
    "Edit Profile",
    "My Bookings",
    "Coupons",
    "Refer & Earn",
    "Help & Support",
    "Logout"
    // "Wishlist",
  ];
  List<IconData> yourInfoListIcon = [
    Icons.wallet,
    Icons.edit,
    Icons.calendar_month,
    Icons.card_giftcard,
    Icons.person_add_alt,
    Icons.support,
    Icons.login
    // Icons.password,
    // Icons.favorite_outlined,
  ];

  // Other information
  // List<String> otherInfoListText = ["Help & Support","Logout"];
  // List<IconData> otherInfoListIcon = [
  //   Icons.support,
  //   Icons.login
  // ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      body: Column(
        children: [
          // Profile Settings Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ProfileComp().buildYourInfoTitle(),
            buildYourInformationList(),

            // ProfileComp().buildOtherInfoTitle(),
            // buildOtherInformationList(),
          ],
        ),
        ],
      ),
    );
  }

  PreferredSize appBar(){
    return PreferredSize(
      preferredSize: Size.fromHeight(h * 0.20),
      child: AppBar(
        backgroundColor: pri,
        centerTitle: true,
        automaticallyImplyLeading: false,
        flexibleSpace: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: ClipOval(
                        child: Image.asset('assets/logo/logo-wbg.png',fit: BoxFit.fill),
                      ),
                    ),
                    SizedBox(height: 10,),
                    TextWidget(text: "$userName",color: priBg,fontsize: bodyLarge,fontWeight: bold,),
                    TextWidget(text: "$userEmail",color: priBg,fontsize: bodyLarge,fontWeight: normal,),
                  ],
                ),
              ],
            ),
          ),
        ),
      )
    );
  }

  Widget buildImageSection(){
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(12),bottomRight: Radius.circular(12))
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 50),
          CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage('assets/images/profile_image.jpg'), // Replace with your image
          ),
          SizedBox(height: 10),
          Text(
            'Sid',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: priBg
            ),
          ),
          Text(
            'Sid@gmail.com',
            style: TextStyle(
              color: priBg,
              fontSize: 14,
            ),
          ),
          SizedBox(height: 12),
         //edit bttn
          buildEditBttn(),

          SizedBox(height: 20,)
        ],
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget buildSettingsCard(List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(children: items),
    );
  }

  Widget buildSettingsItem(IconData icon, String title) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.black),
          title: Text(title),
          trailing: Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {}, // Add navigation or actions here
        ),
      ],
    );
  }



  // build Your Information
  Widget buildYourInformationList() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
      ),
      child: ListView.builder(
        padding: EdgeInsets.all(10),
          shrinkWrap: true,
          itemCount: yourInfoListText.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return ListTile(
              onTap: () => onTapYourInformation(index),
              leading: Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.grey[200],
                  ),
                  child: Icon(
                    yourInfoListIcon[index],
                    size: 18,
                  )),
              title: TextWidget(text: yourInfoListText[index]),
              trailing: index == 0 ? TextWidget(text: "--",fontWeight: bold,fontsize: bodyLarge,) : const Icon(Icons.navigate_next),
            );
          }),
    );
  }

  // Widget buildOtherInformationList() {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: priBg,
  //     ),
  //     child: ListView.builder(
  //       padding: EdgeInsets.all(10),
  //       shrinkWrap: true,
  //       physics: const NeverScrollableScrollPhysics(),
  //       itemCount: otherInfoListText.length,
  //       itemBuilder: (context, index) {
  //       return ListTile(
  //         onTap: () => onTapOtherInformation(index),
  //         leading: Container(
  //             height: 30,
  //             width: 30,
  //             decoration: BoxDecoration(
  //               borderRadius: BorderRadius.circular(20),
  //               color: Colors.grey[200],
  //             ),
  //             child: Icon(
  //               otherInfoListIcon[index],
  //               size: 18,
  //             )),
  //         title: TextWidget(text: otherInfoListText[index]),
  //         trailing: const Icon(Icons.navigate_next),
  //       );
  //     },)
  //   );
  // }


  Widget buildEditBttn(){
    return  InkWell(
      onTap:() {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => UpdateProfile(),));
      } ,
      child: Container(
        height: 30,
        width: 100,
        decoration: BoxDecoration(
            color: Colors.teal[300],
            borderRadius: BorderRadius.circular(10)
        ),
        child: Center(child: TextWidget(text: "Edit Profile",color: priBg,)),
      ),
    );
  }


  // onTapYourInformation
  void onTapYourInformation(i) {
    // login
    if (true) { // change to token != null && token != ''
      switch (i) {
        case 0:
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //     builder: (context) => const OrderHistory(),
          //   ),
          // );
          break;
        case 1:
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => UpdateProfile(),
            ),
          );
          break;
        case 2:
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const MyBooking(),
            ),
          );
          break;
          case 3:
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => Coupons(),
          ),
        );
        break;
        case 4:
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const ReferEarn(),
            ),
          );
          break;
        case 5:
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const HelpSupport(),
            ),
          );
          break;
        case 6: onTapLogout();
          break;
      }
    }
    // not login
    else {
      Toast().warnToastMessage(context, "Login please!");
    }
  }



  // onTapOtherInformation
  void onTapOtherInformation(i) async {
    switch (i) {
      case 0:
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const HelpSupport(),
        ),
      );
        break;
      case 1: onTapLogout();
        break;
    }
  }


  // on tap logout
    void onTapLogout() async {
      var result = await FlutterPlatformAlert.showAlert(
        windowTitle: 'Logout',
        text: 'Are you sure you want to log out?',
        alertStyle: AlertButtonStyle.okCancel,
        iconStyle: IconStyle.question,
      );

      // Handle the result
      if (result == AlertButton.okButton) {
        setState(() {
          loader = false;
        });
        SharedPreferencePlugin().clearPreferences().then(
              (value) {
            // Calling Data Provider
            Provider.of<DataProvider>(context, listen: false).clearLoginInfo();
            Future.delayed(const Duration(seconds: 2), () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => Welcome()),
                    (Route<dynamic> route) => false, // remove all previous routes
              );
            });
          },
        );
      }
    }



}
