import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/config/auth.dart';
import 'package:new_fresh_plus/core/extention.dart';
import 'package:new_fresh_plus/core/utils/constants.dart';
import 'package:new_fresh_plus/database/my_database.dart';
import 'package:new_fresh_plus/fresh_app.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await checkIfLoggedInUser();
  await ScreenUtil.ensureScreenSize();
  final prefs = await SharedPreferences.getInstance();
  bool? isEnglish = prefs.getBool('isEnglish');


  
  runApp(FreshPlusApp(
    isEnglish: isEnglish,
  ));


}


checkIfLoggedInUser() async {
   var prefs = await SharedPreferences.getInstance();
  String? userToken =
  prefs.getString("id");
  if (userToken.isNullOrEmpty()) {
    isLoggedInUser = false;
  } else {
    isLoggedInUser = true;
    var retrievedUser = await MyDataBase.getUserById(auth.currentUser?.uid??"");
    SharedData.user = retrievedUser;
  }
}
