import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/views/booking_list.dart';
import 'package:spaclubapp/views/dashboard.dart';
import 'package:spaclubapp/views/profile.dart';
import 'package:spaclubapp/views/search.dart';
import 'package:spaclubapp/views/spa_shop.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  _BottomBarState createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
  TextStyle(fontSize: 30, fontWeight: FontWeight.w600);
  static const List<Widget> _widgetOptions = <Widget>[
    Dashboard(),
    Search(),
    SpaShop(),
    BookingList(),
    Profile()
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth * 0.04;
    final iconSize = screenWidth < 360 ? 20.0 : 24.0;
    final gap = screenWidth < 360 ? 4.0 : 8.0;
    final tabPaddingH = screenWidth < 360 ? 10.0 : 14.0;
    final tabPaddingV = screenWidth < 360 ? 8.0 : 10.0;

    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: priBg,
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(30),
            topLeft: Radius.circular(30),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding, vertical: screenWidth < 360 ? 14 : 20),
            child: GNav(
              rippleColor: Colors.purple[50]!,
              gap: gap,
              activeColor: Colors.white,
              iconSize: iconSize,
              duration: const Duration(milliseconds: 400),
              tabBackgroundColor: pri,
              color: Colors.black,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              padding: EdgeInsets.symmetric(
                  horizontal: tabPaddingH, vertical: tabPaddingV),
              tabs: const [
                GButton(icon: LineIcons.home, text: 'Home'),
                GButton(icon: LineIcons.search, text: 'Search'),
                GButton(icon: LineIcons.shoppingBag, text: 'Shop'),
                GButton(icon: LineIcons.calendar, text: 'Book'),
                GButton(icon: LineIcons.user, text: 'Profile'),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() => _selectedIndex = index);
              },
            ),
          ),
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:google_nav_bar/google_nav_bar.dart';
// import 'package:line_icons/line_icons.dart';
// import 'package:spaclubapp/typography.dart';
// import 'package:spaclubapp/views/booking_list.dart';
// import 'package:spaclubapp/views/dashboard.dart';
// import 'package:spaclubapp/views/profile.dart';
// import 'package:spaclubapp/views/search.dart';
// import 'package:spaclubapp/views/spa_shop.dart';
//
// class BottomBar extends StatefulWidget {
//   const BottomBar({super.key});
//
//   @override
//   _BottomBarState createState() => _BottomBarState();
// }
//
// class _BottomBarState extends State<BottomBar> {
//   int _selectedIndex = 0;
//   static const TextStyle optionStyle =
//   TextStyle(fontSize: 30, fontWeight: FontWeight.w600);
//   static const List<Widget> _widgetOptions = <Widget>[
//     Dashboard(),
//     Search(),
//     SpaShop(),
//     BookingList(),
//     Profile()
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: _widgetOptions.elementAt(_selectedIndex),
//       ),
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           color: priBg,
//           borderRadius: const BorderRadius.only(
//             topRight: Radius.circular(30),
//             topLeft: Radius.circular(30),
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
//             child: SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: GNav(
//                 rippleColor: Colors.purple[50]!,
//                 gap: 8,
//                 activeColor: Colors.white,
//                 iconSize: 24,
//                 duration: const Duration(milliseconds: 400),
//                 tabBackgroundColor: pri,
//                 color: Colors.black,
//
//                 mainAxisAlignment: MainAxisAlignment.start,
//
//                 padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//
//                 tabs: const [
//                   GButton(icon: LineIcons.home, text: 'Home'),
//                   GButton(icon: LineIcons.search, text: 'Search'),
//                   GButton(icon: LineIcons.shoppingBag, text: 'Shop'),
//                   GButton(icon: LineIcons.calendar, text: 'Book'),
//                   GButton(icon: LineIcons.user, text: 'Profile'),
//                 ],
//
//                 selectedIndex: _selectedIndex,
//                 onTabChange: (index) {
//                   setState(() => _selectedIndex = index);
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

