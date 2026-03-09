import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/plugins/shared_storage.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/views/bottom_bar.dart';
import 'package:spaclubapp/views/welcome.dart';

var logger = Logger();
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Shared Preferences
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  token = prefs.getString(SharedPreferencePlugin().tokenKey) ?? '';
  userName = prefs.getString(SharedPreferencePlugin().userNameKey);
  userEmail = prefs.getString(SharedPreferencePlugin().userEmailKey);
  role = prefs.getString(SharedPreferencePlugin().userRoleKey);
  userId = prefs.getInt(SharedPreferencePlugin().userIdKey);
  gAddress = prefs.getString(SharedPreferencePlugin().userAddresskey);

  runApp(
      ChangeNotifierProvider(
      create: (_) => DataProvider(),
      child:  MyApp(
        mToken: token,
        mUserName: userName,
        mUserEmail: userEmail,
        mUserRole : role,
        mUserId: userId,
      )));
}

class MyApp extends StatefulWidget {
  String? mToken;
  String? mUserName;
  String? mUserEmail;
  String? mUserRole;
  int? mUserId;
   MyApp({super.key,this.mUserName,this.mUserEmail,this.mToken,this.mUserRole,this.mUserId});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'spa club',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: priBg),
      ),
      navigatorKey: navigatorKey,
      home:  widget.mToken != null && widget.mToken!.isNotEmpty ? BottomBar() : Welcome(),
    );
  }
}
