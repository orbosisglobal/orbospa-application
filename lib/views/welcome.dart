import 'package:flutter/material.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/views/login.dart';
import 'package:spaclubapp/views/user_details.dart';
import 'package:spaclubapp/widgets/text.dart';


class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade300, Colors.purple.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 100),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //header logo
                  Image.asset("assets/logo/logo-wbg.png",width: 200,),
                  SizedBox(height: 20),
                  TextWidget(text: 'Welcome to Orbosis',color: priBg,fontsize: headlineSmall+2,textAlign: TextAlign.center,fontWeight: bold,),
                  SizedBox(height: 20),
                  SizedBox(
                    width: w / 1.5,
                      child: TextWidget(text: 'Your Sanctuary for wellness and relaxation',fontsize: bodyMedium,color: priBg,textAlign: TextAlign.center,)),
                  SizedBox(height: 30),
                  buildSigningBttn(),
                  SizedBox(height: 30),
                  buildCreateAccountBttn()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildHeader(){
    return Container(
      width: 150,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
              color: priBg
          )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.spa_outlined,color: priBg,size: 20,),
          SizedBox(width: 5),
          TextWidget(text: "Spa Club",fontsize: bodyLarge,fontWeight: bold,color: priBg,)
        ],
      ),
    );
  }

  Widget buildLogo(){
    return CircleAvatar(
        backgroundColor: priBg,
        radius: 40,
        child:Icon(Icons.spa_outlined,size: 50,color: pri,));
  }

  Widget buildSigningBttn() {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
      },
      child: Container(
        height: 50,
        width: 320,
        decoration: BoxDecoration(
            color: priBg, borderRadius: BorderRadius.circular(30)),
        child: Center(
            child: Text(
              'Sign In',
              style: TextStyle(fontSize: bodyMedium, color: Colors.purple),
            )),
      ),
    );
  }

  Widget buildCreateAccountBttn() {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => UserDetails()));
      },
      child: Container(
        height: 50,
        width: 320,
        decoration: BoxDecoration(
          border: Border.all(color: priBg),
            color: Colors.transparent, borderRadius: BorderRadius.circular(30)),
        child: Center(
            child: Text(
              'Create Account',
              style: TextStyle(fontSize: bodyMedium, color: priBg),
            )),
      ),
    );
  }
}
