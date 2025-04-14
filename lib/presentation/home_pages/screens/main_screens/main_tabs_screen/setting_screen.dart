// import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/config/auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../../../core/utils/constants.dart';
import '../../../../../../../core/utils/icon_brocken.dart';
import '../../../../../config/base/dialog_utils.dart';
import '../../../../../core/utils/alert/adds_alert/custom_alert_for_adds.dart';
import '../../../../../core/utils/alert/alert_all_users/allusers_country_alert.dart';
import '../../../../../core/utils/alert/alert_orders/alert_country_order.dart';
import '../../../../../core/utils/alert/alert_product/custom_alert_country_product.dart';
import '../../../../../core/utils/alert/categories_alert/custom_alert.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../auth_screen/login_by_cubit/new_login_screen.dart';
import '../../../../cubit/app_cubit/home_cubit.dart';
import '../../../../cubit/app_cubit/home_states.dart';
import '../../../../widget/widgets/platte.dart';
import '../../../widgets/material_widgets/default_line_widget.dart';
import '../../../widgets/material_widgets/navigate_widget.dart';
import '../../settings_screens/change_password.dart';
import '../../settings_screens/profile_screen.dart';
import '../../settings_screens/about_us.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final padding = const EdgeInsets.symmetric(horizontal: 20);

  void _launcherUrl(int value) async {
    String url = "";
    if (value == 1) {
      url = "https://wa.me/+966590300672";
    }
    else if (value == 2) {
      url = "https://freshplus-sa.com/";
    } else if (value == 3) {
      url = "https://freshplus-sa.com/";
    } else if (value == 4) {
      url = "mailto:info@FreshPlus-sa.com";
    }else if (value == 5) {
      url = "https://eauthenticate.saudibusiness.gov.sa/certificate-details";
    }

    final Uri uri = Uri.parse(url);
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw "can\,t launch url";
    }
  }
Future<void> deleteUserAccount() async {
  try {
  await FirebaseAuth.instance.currentUser!.delete();

  } on FirebaseAuthException catch (e) {
   debugPrint(e.toString());

    if (e.code == "requires-recent-login") {
      await _reauthenticateAndDelete();
    } else {
      // Handle other Firebase exceptions
    }
  } catch (e) {
   debugPrint(e.toString());

    // Handle general exception
  }
}


Future<void> _reauthenticateAndDelete() async {
  try {
    final providerData = auth.currentUser?.providerData.first;

    if (AppleAuthProvider().providerId == providerData!.providerId) {
      await auth.currentUser!
          .reauthenticateWithProvider(AppleAuthProvider());
    } else if (GoogleAuthProvider().providerId == providerData.providerId) {
      await auth.currentUser!
          .reauthenticateWithProvider(GoogleAuthProvider());
    }

    await auth.currentUser?.delete();
  } catch (e) {
    // Handle exceptions
  }
}
  
  
bool isVisible =false;
  
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, states) {},
      builder: (context, states) {
        return Drawer(
          child: Material(
            color: Colors.white60,
            child: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ListTileTheme(
                  textColor: Colors.black,
                  iconColor: Colors.black,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30.0, vertical: 10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            ///profile
                            ListTile(
                              onTap: () {
                                ///change password
                                navigateTo(context, const ProfileScreen());
                                //navigateTo(context, FavoriteWordsRoute(favoriteItems:books2,));
                              },
                              leading: const Icon(
                                IconBroken.Profile,
                              ),
                              title: Text(
                                AppCubit.get(context).isArabic
                                    ? 'الصفحة الشخصية'
                                    : 'Profile',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            ///change password
                            ListTile(
                              onTap: () {
                                ///change password
                                navigateTo(context, ChangePassword());
                                //navigateTo(context, FavoriteWordsRoute(favoriteItems:books2,));
                              },
                              leading: const Icon(
                                IconBroken.Lock,
                              ),
                              title: Text(
                                AppCubit.get(context).isArabic
                                    ? 'تغيير الرقم السري'
                                    : 'Change Password',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            //const SizedBox(height: 16),

                            ///About us

                            ListTile(
                              onTap: () {
                                navigateTo(context, const AboutUsScreen());
                              },
                              leading: const Icon(
                                IconBroken.User1,
                              ),
                              title: Text(
                                AppCubit.get(context).isArabic
                                    ? 'سياسة الخصوصية'
                                    : 'Privacy Policy',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            /// language
                            ListTile(
                              onTap: () {
                                AppCubit.get(context).changeAppLanguage();
                              },
                              leading: Icon(
                                Icons.language_outlined,
                                color: Colors.black.withOpacity(0.8),
                              ),
                              title: Row(
                                children: [
                                  Text(
                                    AppCubit.get(context).isArabic
                                        ? 'اللغة :'
                                        : 'Language :',
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10.0,
                                  ),
                                  Text(
                                    AppCubit.get(context).isArabic
                                        ? 'English'
                                        : 'العربية',
                                    style:  TextStyle(color: AppColors.primary),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            ///contact us
                            Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Row(
                                children: [
                                  SpinKitDancingSquare(
                                    size: 25,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return const DecoratedBox(
                                        decoration: BoxDecoration(
                                          color: Colors.black,
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(
                                    width: 30.0,
                                  ),
                                  Text(
                                    AppCubit.get(context).isArabic
                                        ? 'تواصل معنا'
                                        : 'Contact us',
                                    style: kBodyText.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                        fontSize: 20.0),
                                  ),
                                  const Spacer(),
                                  const Icon(IconBroken.Arrow___Down_2)
                                ],
                              ),
                            ),
                            ListTile(
                              onTap: () {
                                _launcherUrl(1);
                              },
                              leading: const Icon(
                                IconlyBroken.chat,
                              ),
                              title: Text(
                                AppCubit.get(context).isArabic
                                      ? '   الواتس اب'
                                    : 'wha,s up',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            ListTile(
                              onTap: () {
                                _launcherUrl(4);
                              },
                              leading: const Icon(
                                IconlyBroken.message,
                              ),
                              title: Text(
                                AppCubit.get(context).isArabic
                                    ? 'البريد الألكتروني'
                                    : 'Email',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            ListTile(
                              onTap: () {
                                _launcherUrl(5);
                              },
                              leading: SizedBox(
                                width: 20,
                                height: 20,
                                child: Center(
                                  child: Image.asset(
                                    'assets/images/saudi.png',
                                    fit: BoxFit.cover,
                                    width: 300,
                                    height: 300,
                                  ),
                                ),
                              ),
                              title: Text(
                                AppCubit.get(context).isArabic
                                    ? 'توثيق المركز السعودى للاعمال'
                                    : 'Saudi Business Center Documentation',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            /*
                            ///whatsapp
                            ListTile(
                              onTap: () {
                                _launcherUrl(1);
                              },
                              leading: const Icon(
                                IconBroken.Call,
                              ),
                              title: Text(
                                AppCubit.get(context).isArabic
                                    ? 'واتس اب'
                                    : 'WhatsApp',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            //const SizedBox(height: 16),

                            ///telegram
                            ListTile(
                              onTap: () {
                                _launcherUrl(3);
                              },
                              leading: const Icon(
                                IconBroken.Send,
                              ),
                              title: Text(
                                AppCubit.get(context).isArabic
                                    ? 'تليجرام'
                                    : 'Telegram',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                             */

                            const SizedBox(height: 16),
                            defaultLine(),
                            const SizedBox(height: 5),
                            defaultLine(),
                            const SizedBox(height: 16),

                            ///log out
                            ListTile(
                              onTap: () {
                                DialogUtils.showMessage(
                                    context,AppCubit.get(context).isArabic? 'هل تريد تسجيل الحروج ؟'
                                    :'Do you want to Logout ?',
                                    posActionTitle: AppCubit.get(context).isArabic? 'نعم':'yes',
                                    posAction: () async {
                                  var prefs = await SharedPreferences.getInstance();

                                  SharedData.user = null;
                                  prefs.remove("uId");
                                  prefs.remove("id");
                                  // FirebaseAuth.instance.signOut();
                                  navigateAndFinish(context, LoginScreen());
                                }, negActionTitle: AppCubit.get(context).isArabic?'لا':'No', negAction: () {});
                              },
                              leading: const Icon(
                                IconBroken.Logout,
                              ),
                              title: Text(
                                AppCubit.get(context).isArabic
                                    ? 'تسجيل الخروج'
                                    : 'Logout',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),


                            const SizedBox(height: 16),
                            defaultLine(),
                            const SizedBox(height: 5),
                            defaultLine(),
                            const SizedBox(height: 16),

                            ///delete account
                            ListTile(
                                onTap: () {
                                    setState(() {
                                      isVisible=!isVisible ;
                                    });
                                   },
                                leading: Icon(
                                  IconBroken.Arrow___Down_2,
                                  color: Colors.red[600]!,
                                ),
                                title: Text(
                                  AppCubit.get(context).isArabic
                                      ? 'حذف الحساب'
                                      : 'Delete account',
                                  style: TextStyle(
                                    color: Colors.red[600]!,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),



                            Visibility(
                              visible: isVisible,
                              child: ListTile(
                                onTap: () {
                                  DialogUtils.showMessage(
                                      context,AppCubit.get(context).isArabic? 'هل تريد حذف الحساب نهائيا؟'
                                      :'Do you want to delete account ?',
                                      posActionTitle: AppCubit.get(context).isArabic? 'نعم':'yes',
                                      posAction: () async {
                                    var prefs = await SharedPreferences.getInstance();

                                    SharedData.user = null;
                                    prefs.remove("uId");
                                    prefs.remove("id");
                                    deleteUserAccount();
                                    // FirebaseAuth.instance.signOut();
                                    navigateAndFinish(context, LoginScreen());
                                  }, negActionTitle: AppCubit.get(context).isArabic?'لا':'No', negAction: () {});
                                },
                                leading: Icon(
                                  IconBroken.Delete,
                                  color: Colors.red[600]!,
                                ),
                                title: Text(
                                  AppCubit.get(context).isArabic
                                      ? 'تأكيد حذف الحساب '
                                      : 'Confirm Delete account',
                                  style: TextStyle(
                                    color: Colors.red[600]!,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            //الخطوط
                            // const SizedBox(height: 16),
                            // defaultLine(),
                            // const SizedBox(height: 5),
                            // defaultLine(),
                            // const SizedBox(height: 16),

                            // const SizedBox(height: 16),

                            // ///***************************************

                            // ///Admin Screens
                            // Center(
                            //   child: Text(
                            //     AppCubit.get(context).isArabic
                            //         ? 'لوحه التحكم'
                            //         : 'Dashboard',
                            //     style: TextStyle(
                            //         fontSize: 20.0,
                            //         color: AppColors.primary,
                            //         fontFamily: 'jannah'),
                            //   ),
                            // ),
                            //
                            // //const SizedBox(height: 10),
                            //
                            // // ///Add New Category
                            // ListTile(
                            //   onTap: () {
                            //     //Navigator.pushNamed(context, Routes.addCategoryItem);
                            //     showDialog(
                            //       context: context,
                            //       builder: (BuildContext context) {
                            //         return CustomAlertCountriesDialog();
                            //       },
                            //     );
                            //   },
                            //   leading: const Icon(
                            //     IconBroken.Category,
                            //   ),
                            //   title: Text(
                            //     AppCubit.get(context).isArabic
                            //         ? ' التحكم في الاقسام'
                            //         : 'Manage Category',
                            //
                            //     //AppCubit.get(context).isDark ?'Light Mode':'Dark mode'
                            //   ),
                            // ),
                            //
                            // //const SizedBox(height: 10),
                            //
                            // ///Add New Product
                            // ListTile(
                            //   onTap: () {
                            //     showDialog(
                            //       context: context,
                            //       builder: (BuildContext context) {
                            //         return CustomAlertCountriesProductDialog();
                            //       },
                            //     );
                            //
                            //     //Navigator.pushNamed(context, Routes.addNewProducts);
                            //   },
                            //   leading: const Icon(
                            //     IconBroken.Paper_Plus,
                            //   ),
                            //   title: Text(
                            //     AppCubit.get(context).isArabic
                            //         ? ' التحكم في المنتجات'
                            //         : 'Manage Products',
                            //     //AppCubit.get(context).isDark ?'Light Mode':'Dark mode'
                            //   ),
                            // ),
                            //
                            // ///see all users
                            // ListTile(
                            //   onTap: () {
                            //     showDialog(
                            //       context: context,
                            //       builder: (BuildContext context) {
                            //         return CustomAlertAllUsersCountriesDialog();
                            //       },
                            //     );
                            //
                            //     ///CustomAlertAllUsersCountriesDialog
                            //     //navigateTo(context, SeeAllUsers());
                            //   },
                            //   leading: const Icon(
                            //     IconBroken.User1,
                            //   ),
                            //   title: Text(
                            //     AppCubit.get(context).isArabic
                            //         ? 'كل المستخدمين'
                            //         : 'All Users',
                            //   ),
                            // ),
                            //
                            // ListTile(
                            //   onTap: () {
                            //     showDialog(
                            //       context: context,
                            //       builder: (BuildContext context) {
                            //         return CustomAlertOrdersCountriesDialog();
                            //       },
                            //     );
                            //
                            //     ///CustomAlertAllUsersCountriesDialog
                            //     //navigateTo(context, SeeAllUsers());
                            //   },
                            //   leading: const Icon(
                            //     IconBroken.Paper,
                            //   ),
                            //   title: Text(
                            //     AppCubit.get(context).isArabic
                            //         ? 'اداره الطلبات'
                            //         : 'Manage Order',
                            //   ),
                            // ),
                            //
                            //
                            // ListTile(
                            //   onTap: () {
                            //     showDialog(
                            //       context: context,
                            //       builder: (BuildContext context) {
                            //         return CustomAlertCountriesDialogForAdds();
                            //       },
                            //     );
                            //
                            //     ///CustomAlertAllUsersCountriesDialog
                            //     //navigateTo(context, SeeAllUsers());
                            //   },
                            //   leading: const Icon(
                            //     IconBroken.Paper_Plus,
                            //   ),
                            //   title: Text(
                            //     AppCubit.get(context).isArabic
                            //         ? 'اضافة اعلان'
                            //         : 'Add Ads ',
                            //   ),
                            // ),


                            ///***************************************

                            
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // void _showLanguageAlertDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return Material(
  //         type: MaterialType.transparency,
  //         child: CupertinoAlertDialog(
  //           title: Text(AppLocalizations.of(context)!.select_lang),
  //           content: LangBottomSheet(),
  //           actions: [
  //             CupertinoDialogAction(
  //               child: Text(
  //                 AppLocalizations.of(context)!.close,
  //                 style: const TextStyle(
  //                     color: Colors.black, fontWeight: FontWeight.bold),
  //               ),
  //               onPressed: () {
  //                 Navigator.of(context).pop();
  //               },
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  // void showLangBottomSheet() {
  //   showModalBottomSheet(
  //       context: context,
  //       builder: (BuildContext context) {
  //         return LangBottomSheet();
  //       });
  // }
}
