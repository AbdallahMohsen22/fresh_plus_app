import 'dart:async';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/core/extention.dart';
import 'package:new_fresh_plus/presentation/begin_pages/screens/first_home.dart';
import 'package:new_fresh_plus/presentation/home_pages/screens/main_screens/main_home_screen.dart';
import '../../home_pages/widgets/material_widgets/navigate_widget.dart';



class SplashBody extends StatefulWidget {
  const SplashBody({Key? key}) : super(key: key);

  @override
  _SplashBodyState createState() => _SplashBodyState();
}

class _SplashBodyState extends State<SplashBody>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  

  _goNext() =>
   !isLoggedInUser? 
    navigateAndFinish(context, const FirstShowScreen()) :
    navigateAndFinish(context, const MainHomeScreen());

   
  _startDelay() {
    _timer = Timer(const Duration(milliseconds: 5000), () => _goNext());
  }

  @override
  void initState() {
    super.initState();
    _startDelay();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
      body:    Center(
        child: SizedBox(
          height: 200,
          width: 200,
          child: Image.asset(
            'assets/images/new_logo.png',
            fit: BoxFit.contain,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
      ),
    );
  }
}
