import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_strings.dart';
import '../../core/utils/hex_color.dart';

ThemeData appTheme() {
  return ThemeData(

    primaryColor: AppColors.primary,
    hintColor: AppColors.hint,
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryTextTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 28, color: Colors.black, fontWeight: FontWeight.w900),
      displayMedium: TextStyle(fontSize: 24, color: Colors.black, fontWeight: FontWeight.w900),
      displaySmall: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w700),
      headlineMedium: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.w700),
      headlineSmall: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w700),
      titleLarge: TextStyle(fontSize: 14, color: Colors.black,),
      titleMedium: TextStyle(fontSize: 16, color: Colors.black,),
      titleSmall: TextStyle(fontSize: 16, color: Colors.black,),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.black,),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.black,),
      labelLarge: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w700),
    ),

    textTheme: const TextTheme(
      bodyMedium: TextStyle(
          height: 1.3,
          fontSize: 22,
          color: Colors.black,
          fontWeight: FontWeight.bold),
    ),
    appBarTheme: AppBarTheme(
        centerTitle: true,
        color: HexColor('#186A3B'),
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Colors.white
        ),
        titleTextStyle: const TextStyle(
            color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500)),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.lightScaffoldBackgroundColor,
        elevation: 0 ,

        selectedIconTheme: IconThemeData(
          color:Colors.green,
        ),
        unselectedIconTheme:  IconThemeData(
          color: Colors.black,
        ),

        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.black
    ),



    //fontFamily: 'jannah',
  );
}

class MyTheme{
  static const Color lightPrimary=Color(0xFF5D9CEC);
  static const Color colorGrey=Color(0xFFC8C9CB);
  static const Color lightScaffoldBackgroundColor=Color(0xFFF4F6F7 );

  static final lightTheme=ThemeData(
    fontFamily: AppStrings.fontFamily,
    primaryColor: lightPrimary,
    scaffoldBackgroundColor: lightScaffoldBackgroundColor,
    hintColor: AppColors.hint,
    brightness: Brightness.light,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(
          height: 1.3,
          fontSize: 22,
          color: Colors.black,
          fontWeight: FontWeight.bold),
    ),
    appBarTheme: const AppBarTheme(
        centerTitle: true,
        color: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
            color: Colors.black, fontSize: 20, fontWeight: FontWeight.w500)),


    bottomSheetTheme:const BottomSheetThemeData(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
            )
        )
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.transparent,
      elevation: 0 ,

      selectedIconTheme: IconThemeData(
        color:Colors.green,
      ),
      unselectedIconTheme:  IconThemeData(
        color: Colors.black,
      ),

      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.black
    ),
  );


  ///dark
  static const Color darkPrimary =Color(0xFF141A2E);
  static const Color yellow =Color(0xFFA9CCE3);

  static const Color darkScaffoldBackgroundColor=Color(0xFF243447);
  static final ThemeData darkTheme=ThemeData(
    primaryColor: darkPrimary,
    scaffoldBackgroundColor:darkScaffoldBackgroundColor,

    bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor:darkPrimary,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18.0),
            )
        )
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        color: Colors.white,
        fontSize: 18.0,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: Colors.white,
        fontSize: 16.0,
        fontWeight: FontWeight.w600,
      ),
    ),
    appBarTheme: const AppBarTheme(
        iconTheme: IconThemeData(
            color: Colors.white
        ),
        color: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w500
        )
    ),
    bottomNavigationBarTheme: const  BottomNavigationBarThemeData(
      backgroundColor: Colors.transparent,
      elevation: 0 ,
      showSelectedLabels: true,
      showUnselectedLabels: false,
      selectedIconTheme: IconThemeData(
        size: 36.0,
        color:colorGrey,
      ),
      unselectedIconTheme:  IconThemeData(
        size: 24.0,
        color: darkPrimary,
      ),
      selectedLabelStyle: TextStyle(
          color:colorGrey
      ),
      selectedItemColor: colorGrey,
    ),
  );

}


