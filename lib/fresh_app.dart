import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:new_fresh_plus/presentation/begin_pages/screens/splash_screen.dart';
import 'package:new_fresh_plus/presentation/cubit/app_cubit/home_cubit.dart';
import 'package:new_fresh_plus/presentation/cubit/app_cubit/home_states.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'config/themes/app_theme.dart';
import 'core/utils/app_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class FreshPlusApp extends StatelessWidget {
  late final bool? isEnglish;
  FreshPlusApp({required this.isEnglish});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AppCubit()..changeAppLanguage(
          fromShared: isEnglish
      ),
      child: BlocConsumer<AppCubit,AppStates>(
        listener: (context,state){},
        builder: (context,state){
          return 
          ScreenUtilInit(
          minTextAdapt: true,
          designSize: const Size(375, 812),
          splitScreenMode: true,
          ensureScreenSize: true,
          child : MaterialApp(
            title: AppStrings.appName,
            ///localization
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            locale: 
            AppCubit.get(context).isArabic?const Locale('ar'):const Locale('en'),//Locale(settingsProvider.currentLang),
            theme:appTheme(),
            debugShowCheckedModeBanner: false,
            //onGenerateRoute: AppRoutes.onGenerateRoute,
            home:const SplashScreen(),
          ));
        },
        //child:
      ),
    );
  }
}
