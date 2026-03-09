import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/components/login_comp.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/plugins/shared_storage.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/toast.dart';
import 'package:spaclubapp/views/bottom_bar.dart';
import 'package:spaclubapp/views/user_details.dart';
import 'package:spaclubapp/widgets/text.dart';

import '../services/auth_services.dart';

class Otp extends StatefulWidget {
  final String? mobileNum;
  final int? otp;
  final String? message;

  const Otp({
    super.key,
    required this.mobileNum,
    required this.otp,
    required this.message,
  });

  @override
  State<Otp> createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  final TextEditingController pinController = TextEditingController();
  bool isError = false;
  bool loader = false;

  @override
  void initState() {
    super.initState();
    // Pre-fill for testing — remove in production
    pinController.text = widget.otp.toString();
  }

  // ── Call API from AuthService ──
  Future<void> _handleVerifyOtp() async {
    if (pinController.text != widget.otp.toString()) {
      setState(() => isError = true);
      return;
    }

    setState(() => loader = true);

    final result = await AuthService().verifyOtp(
      widget.mobileNum ?? '',
      widget.otp!,
    );

    setState(() => loader = false);

    if (result['success']) {
      // ── Save to Shared Preferences ──
      SharedPreferencePlugin().saveLoginInfo(
        result['token'],
        result['name'],
        result['email'],
        result['role'],
        result['id'],
      );

      // ── Save to Provider ──
      Provider.of<DataProvider>(context, listen: false).saveLoginInfo(
        result['token'],
        result['name'],
        result['email'],
        result['role'],
        result['id'],
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => BottomBar()),
      );
    } else {
      Toast().errorToastMessage(context, result['message']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: false,
      child: PopScope(
        canPop: false,
        child: Scaffold(body: _buildBody()),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            SizedBox(height: 50),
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
            InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => UserDetails()),
              ),
              child: Image.asset('assets/images/otp_varification.png', width: 120),
            ),
            SizedBox(height: 10),
            // ── Title ──
            Text(
              'Otp Verification',
              style: TextStyle(fontSize: headlineSmall, fontWeight: thinckest),
              textAlign: TextAlign.center,
            ),
            TextWidget(
              text:
              '  We sent an sms with a 4-digit code to your registered phone number. please enter it so we can be sure that this phone number is belongs to you.',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            // ── Pin Field ──

            _buildPinField(),
            SizedBox(height: 20),
            // ── Button / Loader ──
            loader
                ? CircularProgressIndicator(color: Colors.purple)
                : _buildContinueButton(),
            SizedBox(height: 20),
            // ── Resend Row ──
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextWidget(
                  text: "Didn't receive the OTP?",
                  color: Colors.grey[700],
                  fontsize: bodySmall,
                ),
                TextWidget(
                  text: "Resend",
                  color: Colors.purple,
                  fontsize: bodySmall,
                  fontWeight: bold,
                ),
              ],
            ),
            SizedBox(height: 10),
            // ── Change Number ──
            TextWidget(
              text: "Change Phone Number",
              color: Colors.purple[700],
              fontsize: bodyMedium - 1,
              fontWeight: bold,
              textDecoration: TextDecoration.underline,
              decorationColor: Colors.purple[700],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPinField() {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(fontSize: bodyMedium, color: Colors.purple),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        border: isError
            ? Border.all(color: Colors.red)
            : Border.all(color: Colors.blueGrey),
      ),
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Pinput(
        length: 4,
        controller: pinController,
        defaultPinTheme: defaultPinTheme,
        separatorBuilder: (index) => const SizedBox(width: 8),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        hapticFeedbackType: HapticFeedbackType.heavyImpact,
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        onCompleted: (pin) {
          if (pin == widget.otp.toString()) {
            setState(() => isError = false);
            _handleVerifyOtp(); // ✅ Auto verify on pin complete
          } else {
            setState(() => isError = true);
          }
        },
        onChanged: (value) {
          setState(() => isError = false); // Reset error while typing
        },
        cursor: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 9),
              width: 22,
              height: 1,
              color: Colors.blueGrey,
            ),
          ],
        ),
        errorPinTheme: defaultPinTheme.copyBorderWith(
          border: Border.all(color: Colors.redAccent),
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return InkWell(
      onTap: _handleVerifyOtp,
      child: LoginComp().continueBttn(),
    );
  }
}
//pinController.text = widget.otp.toString(); // ← ye testing ke liye hai, production mein hatana//
