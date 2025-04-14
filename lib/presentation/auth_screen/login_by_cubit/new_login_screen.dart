import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/utils/alert/alert_register/custom_alert_country_home.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/icon_brocken.dart';
import '../../../core/utils/constants.dart';
import '../../cubit/app_cubit/home_cubit.dart';
import '../../cubit/app_cubit/home_states.dart';
import '../../home_pages/screens/main_screens/main_home_screen.dart';
import '../../home_pages/widgets/material_widgets/navigate_widget.dart';
import '../../widget/widgets/platte.dart';
import '../cubit/login/login_cubit.dart';
import '../cubit/login/login_states.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var formKey = GlobalKey<FormState>();

  var emailController = TextEditingController();

  var passwordController = TextEditingController();

  bool securedPassword = true;

  bool isLoginSelected = true;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => LoginCubit(),
      child: BlocBuilder<AppCubit, AppStates>(
        builder: (BuildContext context, state) {
          return BlocConsumer<LoginCubit, LoginStates>(
              listener: (context, state) async {
            var prefs = await SharedPreferences.getInstance();
            if (state is LoginErrorState) {
              //print(state.error.toString());
              Constants.showToast(
                  msg: AppCubit.get(context).isArabic
                      ? 'خطأ ف اﻷيميل او الباسورد'
                      : 'Wrong with email or password');
            }
            if (state is LoginSuccessState) {
              Constants.showToast(
                  msg: AppCubit.get(context).isArabic
                      ? 'تم تسجيل الدخول بنجاح'
                      : 'logged in successfully');

              prefs.setString('uId', state.uId);
              navigateAndFinish(context, const MainHomeScreen());
            }
          }, builder: (context, state) {
            return Scaffold(
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                actions: [
                  MaterialButton(
                      onPressed: () {
                        AppCubit.get(context).changeAppLanguage();
                      },
                      child: Row(
                        children: [
                          Text(
                            AppCubit.get(context).isArabic
                                ? 'English'
                                : 'العربية',
                            style: const TextStyle(
                                color: Colors.black, fontSize: 20),
                          ),
                          const SizedBox(
                            width: 5.0,
                          ),
                           Icon(
                            Icons.language_outlined,
                            color: AppColors.primary
                          ),
                        ],
                      ))
                ],
              ),
              body: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Form(
                    key: formKey,
                    child: Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            width: 150,
                            height: 150,
                            child: Center(
                              child: Image.asset(
                                'assets/images/orange_logo.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10.0,
                          ),
                          Text(
                            AppCubit.get(context).isArabic
                                ? 'خليك فريش'
                                : 'Stay Fresh',
                            style: kBodyText.copyWith(
                                fontSize: 30, color: AppColors.primary),
                          ),
                          const SizedBox(
                            height: 10.0,
                          ),
                          Text(
                            AppCubit.get(context).isArabic
                                ? 'تسوق بكل راحة, وأنت جالس في البيت أو في العمل وتوصلك لباب البيت فريش'
                                : 'Shop comfortably, while sitting at home or at work, and have Fresh delivered to your door',
                            style: kBodyText.copyWith(
                                fontSize: 20, color: Colors.grey),
                          ),
                          const SizedBox(
                            height: 10.0,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Column(
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(10, 2, 10, 0),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                        color: Colors.black,
                                      )),
                                  child: TextFormField(
                                    validator: (text) {
                                      if (text == null || text.trim().isEmpty) {
                                        return 'please enter Email Address';
                                      }

                                      if (!ValidationUtils.isValidEmail(text)) {
                                        return 'please enter a valid email';
                                      }
                                      return null;
                                    },
                                    controller: emailController,
                                    style: const TextStyle(
                                        color: Colors.black, fontSize: 14),
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      prefixIcon: const Icon(
                                        IconBroken.User,
                                        color: Colors.black,
                                      ),
                                      contentPadding: const EdgeInsets.fromLTRB(
                                          18.0, 10.0, 18.0, 10.0),
                                      hintText: AppCubit.get(context).isArabic
                                          ? 'البريد الألكتروني'
                                          : 'Email Address',
                                      hintStyle:
                                          const TextStyle(color: Colors.black),
                                    ),
                                    keyboardType: TextInputType.emailAddress,
                                  ),
                                ),
                                const SizedBox(
                                  height: 20.0,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                        color: Colors.black,
                                      )),
                                  padding:
                                      const EdgeInsets.fromLTRB(10, 2, 10, 0),
                                  child: TextFormField(
                                    keyboardType: TextInputType.visiblePassword,
                                    validator: (text) {
                                      if (text == null || text.trim().isEmpty) {
                                        return 'please enter Password';
                                      }
                                      if (text.length < 6) {
                                        return ' Password should be at least 6 chars';
                                      }
                                      return null;
                                    },
                                    obscureText: securedPassword,
                                    controller: passwordController,
                                    style: const TextStyle(
                                        color: Colors.black, fontSize: 14),
                                    decoration: InputDecoration(
                                      contentPadding: const EdgeInsets.fromLTRB(
                                          18.0, 10.0, 18.0, 10.0),
                                      border: InputBorder.none,
                                      prefixIconConstraints:
                                          const BoxConstraints(minWidth: 24),
                                      prefixIcon: const Padding(
                                        padding: EdgeInsets.only(
                                            left: 15, right: 10),
                                        child: Icon(
                                          IconBroken.Lock,
                                          color: Colors.black,
                                          size: 20,
                                        ),
                                      ),
                                      hintText: AppCubit.get(context).isArabic
                                          ? 'الرقم السري'
                                          : 'Password',
                                      hintStyle: const TextStyle(
                                          color: Colors.black, fontSize: 14),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          securedPassword = !securedPassword;
                                          setState(() {});
                                        },
                                        icon: Icon(
                                            securedPassword
                                                ? Icons.visibility
                                                : Icons.visibility_off,
                                            color: Colors.black),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                state is LoginLoadingState
                                    ? SpinKitThreeBounce(
                                        size: 15,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return DecoratedBox(
                                            decoration: BoxDecoration(
                                              color:AppColors.primary,
                                            ),
                                          );
                                        },
                                      )
                                    : GestureDetector(
                                        onTap: () async {
                                          if (formKey.currentState!.validate()) {
                                            LoginCubit.get(context).login(
                                                context,
                                                emailController.text,
                                                passwordController.text);
                                          } else
                                            print('NUll');
                                        },
                                        child: Container(
                                          height: 40,
                                          width: double.infinity,
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 5),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                              boxShadow: const [
                                                BoxShadow(
                                                    blurRadius: 4,
                                                    color: Colors.black26,
                                                    offset: Offset(5, 5))
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                              gradient:  LinearGradient(
                                                  colors: [
                                                    AppColors.primary,
                                                    AppColors.primary
                                                  ])),
                                          child: Text(
                                              AppCubit.get(context).isArabic
                                                  ? 'تسجيل الدخول'
                                                  : 'LogIn',
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                      ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    TextButton(
                                      onPressed: () {
                                        _showForgotPasswordDialog(context);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(color: AppColors.primary, width: 1),
                                            )),
                                        child: Text(
                                          AppCubit.get(context).isArabic
                                              ? 'نسيت كلمة المرور؟'
                                              : 'Forgot Password?',
                                          style: kBodyText.copyWith(
                                              color: AppColors.primary, fontSize: 15),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                TextButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return CustomAlertHomeCountriesDialog();
                                      },
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        border: Border(
                                      bottom: BorderSide(
                                          color:AppColors.primary, width: 1),
                                    )),
                                    child: Text(
                                      AppCubit.get(context).isArabic
                                          ? 'تسجيل حساب جديد'
                                          : 'Add New Account',
                                      style: kBodyText.copyWith(
                                          color:AppColors.primary, fontSize: 15),
                                    ),
                                  ),
                                ),



                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }

  void _showForgotPasswordDialog(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            AppCubit.get(context).isArabic
                ? 'إعادة تعيين كلمة المرور'
                : 'Reset Password',
            style: TextStyle(color: AppColors.primary),
          ),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: emailController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppCubit.get(context).isArabic
                      ? 'الرجاء إدخال البريد الإلكتروني'
                      : 'Please enter your email';
                }
                if (!ValidationUtils.isValidEmail(value)) {
                  return AppCubit.get(context).isArabic
                      ? 'البريد الإلكتروني غير صالح'
                      : 'Invalid email format';
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: AppCubit.get(context).isArabic
                    ? 'البريد الإلكتروني'
                    : 'Email',
                prefixIcon: Icon(Icons.email, color: AppColors.primary),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                AppCubit.get(context).isArabic ? 'إلغاء' : 'Cancel',
                style: const TextStyle(color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  try {
                    await FirebaseAuth.instance.sendPasswordResetEmail(
                        email: emailController.text.trim());
                    Navigator.pop(context);
                    Constants.showToast(
                      msg: AppCubit.get(context).isArabic
                          ? 'تم إرسال رابط إعادة التعيين إلى بريدك الإلكتروني'
                          : 'Password reset link sent to your email',
                    );
                  } on FirebaseAuthException catch (e) {
                    Navigator.pop(context);
                    Constants.showToast(
                      msg: AppCubit.get(context).isArabic
                          ? 'حدث خطأ: ${e.message}'
                          : 'Error: ${e.message}',
                    );
                  }
                }
              },
              child: Text(
                AppCubit.get(context).isArabic ? 'إرسال' : 'Send',
                style: TextStyle(color: AppColors.primary),
              ),
            ),
          ],
        );
      },
    );
  }
}
