import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:spaclubapp/components/update_profile_comp.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/heading.dart';
import 'package:spaclubapp/widgets/text.dart';

class UpdateProfile extends StatefulWidget {

  const UpdateProfile({super.key,});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {

  int? nameId;
  String? name, email, description, bio;

  bool loader = true;
  bool imageLoader = false;
  final double coverHeight = 140;
  final double profileHeight = 130;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController bioController = TextEditingController();

  List<String> uploadOptions = ["Gallery","Camera"];
  List<IconData> uploadOptionsIcon = [CupertinoIcons.photo,CupertinoIcons.camera];
  String? image;

  // Camera Open
  File? cameraImage;
  final ImagePicker cameraPicker = ImagePicker();


  @override
  void initState() {
    super.initState();
    // responseGetUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return mobileView();
  }

  Widget mobileView() {
    return   SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        backgroundColor: priBg,
        appBar: appBar(),
        body: body(),
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      centerTitle: true,
      backgroundColor: pri,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(color: priBg),
      title: TextWidget(
        text: "Update Profile",
        fontsize: bodyLarge+2,
        fontWeight: semiBold,
        letterspacing: 2,
        color: priBg,
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(4.0),
        child: Container(
          color: secBg,
          height: 3,
        ),
      ),
      // actions: [
      //   IconButton(
      //     onPressed: () {
      //       setState(() {
      //         loader = true;
      //       });
      //       // responseUpdateUserProfile();
      //     },
      //     icon: Icon(
      //       CupertinoIcons.checkmark_alt,
      //       size: 26,
      //       color: priBg,
      //     ),
      //   ),
      // ],
    );
  }

  Widget body() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
           Column(
             children: [
               // const SizedBox(height: 20),
               profilePhotoField(),
               // const SizedBox(height: 10),
               // TextWidget(text: '$name', fontWeight: medium, fontsize: bodyLarge,),
               // const SizedBox(height: 20),
      
               const HeadingWidget(text1: "Name",),
               const SizedBox(height: 10,),
               buildNameField(),
               const SizedBox(height: 20),
      
               const HeadingWidget(text1: "Email",),
               const SizedBox(height: 10,),
               buildEmailField(),
               const SizedBox(height: 20),
      
               const HeadingWidget(text1: "Mobile",),
               const SizedBox(height: 10,),
               buildMobileField(),
               const SizedBox(height: 30),
             ],
           ),
      
            // InkWell(
            //   onTap:  deleteConfirmAlert,
            //   child: UpdateProfileComp().buildDeleteBttn(),
            // ),
      
            SizedBox(
                height: 50,
                child: buildUpdateProfileButton())
          ],
        ),
      ),
    );
  }

  Widget profilePhotoField(){
    return Stack(
      alignment: Alignment.center,
      children: [
        editProfileImage(coverHeight, profileHeight),
        Positioned(
          bottom: -2,
          right: -40,
          child: profilePicUpload(),
        ),
      ],
    );
  }

  Widget editProfileImage(coverHeight, profileHeight) {
    return Card(
      elevation: 2,
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: CircleAvatar(
        radius: 50,
        backgroundColor: Colors.grey.shade800,
        backgroundImage: cameraImage != null
            ? FileImage(cameraImage!) // ✅ show local picked image first
            : (image != null
            ? CachedNetworkImageProvider(image!) // show network image if available
            : null),
        child:imageLoader ? const CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.white,
        ) : (cameraImage == null && image == null)
            ? const Icon(
          CupertinoIcons.person_solid,
          color: Colors.blueGrey,
          size: 40,
        )
            : null,
      ),
    );
  }


  //Name field
  Widget buildNameField() {
    return TextFormField(
      controller: nameController,
      enableSuggestions: true,
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.done,
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.all(15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8),
          ),
        ),
        // prefixIcon: prefixIcon,
        hintText: 'Enter Full Name',
        hintStyle: TextStyle(
          fontSize: bodyMedium,
          fontWeight: normal,
        ),
      ),
    );
  }

  //User Name Field
  Widget buildEmailField() {
    return TextFormField(
      enabled: false,
      controller: emailController,
      enableSuggestions: true,
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.done,
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.all(15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8),
          ),
        ),
        // prefixIcon: prefixIcon,
        hintText: 'Enter Email',
        hintStyle: TextStyle(
          fontSize: bodyMedium,
          fontWeight: normal,
        ),
      ),
    );
  }

  //Mobile Field
  Widget buildMobileField() {
    return TextFormField(
      enabled: false,
      controller: mobileNumberController,
      enableSuggestions: true,
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.done,
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.all(15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8),
          ),
        ),
        // prefixIcon: prefixIcon,
        hintText: 'Enter Mobile Number',
        hintStyle: TextStyle(
          fontSize: bodyMedium,
          fontWeight: normal,
        ),
      ),
    );
  }

  //Upload Profile field
  Widget profilePicUpload(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: _showBottomSheet,
          child: Card(
            elevation: 3,
            child: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: priBg,
                ),
                child: const Icon(Icons.add_a_photo_outlined, size: 20)),
          ),
        ),
        const SizedBox(width: 40),
      ],
    );
  }

  // Open options to pick an image
  _showBottomSheet(){
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          // height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            color: priBg,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(5),
              topRight: Radius.circular(5),
            ),
          ),
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: uploadOptions.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  openCamera(index, context);
                  Navigator.pop(context);
                },
                child: UpdateProfileComp().buildModelPopUp(uploadOptionsIcon[index], uploadOptions[index]),
              );
            },
          ),
        );
      },
    );
  }

  // Open Camera
  Future<void> openCamera(index, context) async {
    final XFile? image;
    if(index == 0){
      image = await cameraPicker.pickImage(source: ImageSource.gallery);
    }
    else{
      image = await cameraPicker.pickImage(source: ImageSource.camera);
    }
    if (image != null) {
      setState(() {
        cameraImage = File(image!.path);
        imageLoader = true;
      });
      await Future.delayed(const Duration(milliseconds: 500));
      setState(() {
        imageLoader = false;
      });

      // uploadImage();
    }
  }



  Widget buildUpdateProfileButton(){
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
          color: pri,
          borderRadius: BorderRadius.circular(10)),
      child: Center(child: TextWidget(text: "Update",color: priBg,fontsize: bodyMedium,fontWeight: bold,)),
    );
  }

}
