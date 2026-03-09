import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class ReferEarn extends StatefulWidget {
  const ReferEarn({super.key});

  @override
  State<ReferEarn> createState() => _ReferEarnState();
}

class _ReferEarnState extends State<ReferEarn> {
   String referralCode = "3ABBB56E";
   String appLink =
      "https://play.google.com/store/apps/details?id=club.justurf.justurf_user";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
            color: priBg
        ),
        backgroundColor: pri,
        title: TextWidget(text: "Refer & Earn",color: priBg,fontsize: titleMedium+2,fontWeight: bold,),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            SizedBox(height: 20,),
            Icon(Icons.card_giftcard,size: 50,color: pri,),
            TextWidget(text: "Invite your friend to SpaClub",fontsize: bodyLarge,fontWeight: bold,color: pri,),
            SizedBox(height: 20),
            TextWidget(text: "Share your referral link and app link. Both you and your friend get reward",fontsize: bodySmall),
            SizedBox(height: 30),

            // Referral Code Box
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildInfoBox(referralCode,),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Share.share(
                            "Hey! Download the Justurf app and use my referral code $referralCode.\n\n$appLink");
                      },
                      icon: const Icon(Icons.share, color: Colors.white),
                      label: const Text(
                        "Share Now",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: pri,
                        padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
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

  Widget buildInfoBox(String value,) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: pri.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Your Referral Code",
                    style:
                    const TextStyle(fontSize: 14, color: Colors.black54)),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: referralCode));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Referral code copied!")),
              );
            },
            icon: Icon(Icons.copy, color: pri, size: 22),
          ),
        ],
      ),
    );
  }
}
