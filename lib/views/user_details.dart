import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:spaclubapp/components/login_comp.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class UserDetails extends StatefulWidget {
  const UserDetails({super.key});

  @override
  State<UserDetails> createState() => _UserDetailsState();
}

class _UserDetailsState extends State<UserDetails> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController referralCodeController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: buildBody());
  }
  Widget buildBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 50,
            ),
            Row(
              children: [
                Icon(Icons.arrow_back_ios_new,size: 18,color:Colors.purple,),
                SizedBox(width: 5),
                InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: TextWidget(text: 'Back',color: Colors.purple,))
              ],
            ),
            SizedBox(height: 10),
            Text(
              "What's your Name",
              style: TextStyle(
                fontSize: headlineSmall,
                fontWeight: thinckest,),
            ),
            SizedBox(height: 10),
            //user name
            buildFirstNameField(),
            SizedBox(height: 20),
            buildLastNameField(),
            SizedBox(height: 20),
            buildReferralCodeField(),
            SizedBox(height: 20),
            buildSignUpBttn(),
          ],
        ),
      ),
    );
  }

  Widget buildFirstNameField() {
    return TextFormField(
      controller: firstNameController,
      keyboardType: TextInputType.name,
      decoration: InputDecoration(
          prefixIcon: Icon(
            Icons.person,
            color: Colors.black,
          ),
          hintText: 'First Name',
          hintStyle: TextStyle(color: Colors.grey.shade600),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
    );
  }

  Widget buildLastNameField() {
    return TextFormField(
      controller: lastNameController,
      keyboardType: TextInputType.name,
      decoration: InputDecoration(
          prefixIcon: Icon(
            Icons.person,
            color: Colors.black,
          ),
          hintText: 'Last Name',
          hintStyle: TextStyle(color: Colors.grey.shade600),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
    );
  }

  Widget buildReferralCodeField() {
    return TextFormField(
      controller: referralCodeController,
      keyboardType: TextInputType.name,
      decoration: InputDecoration(
          prefixIcon: Icon(
            Icons.card_giftcard,
            color: Colors.black,
          ),
          hintText: 'Referral Code (Optional)',
          hintStyle: TextStyle(color: Colors.grey.shade600),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
    );
  }


  Widget buildSignUpBttn() {
    return InkWell(
      onTap: () {
        // responseLogin();
      },
      child: Container(
        height: 50,
        width: 320,
        decoration: BoxDecoration(
            color: Colors.purple, borderRadius: BorderRadius.circular(30)),
        child: Center(
            child: Text(
              'Finish Sign Up',
              style: TextStyle(fontSize: bodyMedium, color: priBg),
            )),
      ),
    );
  }
}
