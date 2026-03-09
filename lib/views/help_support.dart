import 'package:flutter/material.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/dummyData/dummydata.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class HelpSupport extends StatefulWidget {
  const HelpSupport({super.key});

  @override
  State<HelpSupport> createState() => _HelpSupportState();
}

class _HelpSupportState extends State<HelpSupport> {

  List<bool> _expanded = [];

  List<String> nameList = ["Call Us","Email US"];
  List<IconData> iconList = [Icons.call,Icons.email_outlined];
  List<String> bttnText = ["Call Now","Send Email"];




  @override
  void initState() {
    super.initState();
    _expanded = List.generate(helpData.length, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: priBg
        ),
        backgroundColor: pri,
        title: TextWidget(text: "Help & Support",color: priBg,fontsize: titleMedium+2,fontWeight: bold,),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //header section
            buildHeaderCard(),
            SizedBox(height: 10),

            //Contact information section
            buildContactInfo(),
            SizedBox(height: 10),

            //Question section
            buildQuestionsList()

          ],
        ),
      ),
    );
  }


  // header card.
  Widget buildHeaderCard(){
    return Card(
      color: pri,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.support_agent,size: 50,color: priBg,),
            TextWidget(text: "We are here to help!",fontsize: titleMedium+2,color: priBg,),
            TextWidget(text: "Get in touch with our support team for any assistance.",fontsize: bodyMedium,color: priBg,)
          ],
        ),
      ),
    );
  }


  //contact information .
  Widget buildContactInfo(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(text: "Contact Information",fontsize: bodyLarge,fontWeight: bold,),
        SizedBox(height: 10),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 2,
          itemBuilder: (context, index) {
            return Card(
              color: priBg,
              elevation: 1,
              child: ListTile(
                  leading: Container(
                    decoration: BoxDecoration(
                        color: Colors.purple.shade100,
                        borderRadius: BorderRadius.circular(12)
                    ),
                    height: 40,
                    width: 40,
                    child: Icon(iconList[index],color: pri,),
                  ),
                  title: TextWidget(text: nameList[index],fontsize: bodyMedium,fontWeight: medium,),
                  trailing: Container(
                    decoration: BoxDecoration(
                        color: pri,
                        borderRadius: BorderRadius.circular(12)
                    ),
                    height: 25,
                    width: 80,
                    child:Center(child: TextWidget(text: bttnText[index],color:priBg,)),
                  )
              ),
            );
          },),
      ],
    );
  }


  Widget buildQuestionsList(){
    return SizedBox(
      height: h/2.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(text: "Frequently asked Question",fontsize: bodyLarge,fontWeight: bold,),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: helpData.length,
              itemBuilder: (context, index) {
                final item = helpData[index];
                return Card(
                  color: priBg,
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 1,
                  child: Theme(
                    data: ThemeData().copyWith(dividerColor: Colors.transparent,splashColor: Colors.transparent,),
                    child: ExpansionTile(
                      title: TextWidget(text:  item["title"],fontsize: bodyMedium,fontWeight: bold,),
                      trailing: Icon(
                        _expanded[index]
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.deepPurple,
                      ),
                      onExpansionChanged: (expanded) {
                        setState(() {
                          _expanded[index] = expanded;
                        });
                      },
                      children: [
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              item["details"]!,
                              style: const TextStyle(fontSize: 15, color: Colors.black87),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }


}
