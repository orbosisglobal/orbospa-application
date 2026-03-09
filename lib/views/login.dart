import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:spaclubapp/components/login_comp.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/toast.dart';
import 'package:spaclubapp/views/otp.dart';
import 'package:spaclubapp/widgets/text.dart';

import '../services/auth_services.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController mobileNumberController = TextEditingController();
  bool loader = false;

  // ── Call API from AuthService ──
  Future<void> _handleLogin() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => loader = true);

    final result = await AuthService().login(mobileNumberController.text.trim());

    setState(() => loader = false);

    if (result['success']) {
      Toast().tostMessage(context, '${result['otp']} OTP generated successfully');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Otp(
            otp: result['otp'],
            message: result['message'],
            mobileNum: mobileNumberController.text.trim(),
          ),
        ),
      );
    } else {
      Toast().warnToastMessage(context, result['message']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildBody());
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 50),
          Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  // ── Back Button ──
                  Row(
                    children: [
                      Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.purple),
                      SizedBox(width: 5),
                      InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        child: TextWidget(text: 'Back', color: Colors.purple),
                      )
                    ],
                  ),
                  // ── Image ──
                  Image.asset("assets/images/mobile.png", width: 120),
                  // ── Title ──
                  Text(
                    'What is your Mobile Number',
                    style: TextStyle(fontSize: headlineSmall, fontWeight: thinckest),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  // ── Mobile Field ──
                  _buildMobileNumberField(),
                  SizedBox(height: 20),
                  // ── Button / Loader ──
                  loader
                      ? CircularProgressIndicator(color: Colors.purple)
                      : _buildContinueButton(),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileNumberField() {
    return TextFormField(
      controller: mobileNumberController,
      keyboardType: TextInputType.phone,
      maxLength: 10,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      validator: (value) {
        if (value == null || value.isEmpty) return "Please enter mobile number";
        if (value.length != 10) return "Mobile number must be 10 digits";
        return null;
      },
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.call, color: Colors.black),
        hintText: 'Mobile Number (10 digits)',
        hintStyle: TextStyle(color: Colors.grey.shade600),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildContinueButton() {
    return InkWell(
      onTap: _handleLogin,
      child: LoginComp().continueBttn(),
    );
  }
}