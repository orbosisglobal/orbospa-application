import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencePlugin {
  String tokenKey = 'tokenKey';
  String userNameKey = 'userNameKey';
  String userEmailKey = 'userEmailKey';
  String userRoleKey = 'userRoleKey';
  String userIdKey = "userIdKey";
  String userAddresskey = "addressKey";

  // saveLoginInfo
  void saveLoginInfo(token,userName,userEmail,userRole,uId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(tokenKey, token);
    await prefs.setString(userNameKey, userName);
    await prefs.setString(userEmailKey, userEmail);
    await prefs.setString(userRoleKey, userRole);
    await prefs.setInt(userIdKey, uId);
  }

  void setAddress(address)async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(userAddresskey, address);
  }

  // clear all stored login info
  Future<bool> clearPreferences() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(tokenKey);
    await prefs.remove(userEmailKey);
    await prefs.remove(userNameKey);
    await prefs.remove(userRoleKey);
    await prefs.remove(userIdKey);
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
}
