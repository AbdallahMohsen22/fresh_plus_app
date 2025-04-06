import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/icon_brocken.dart';
import '../../../core/utils/app_colors.dart';
import '../../cubit/app_cubit/home_cubit.dart';
import '../../cubit/app_cubit/home_states.dart';
import '../../home_pages/screens/location/location_screen.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import '../../widget/widgets/platte.dart';
import '../cubit/register/register_cubit.dart';
import '../cubit/register/register_state.dart';
import 'new_login_screen.dart';


class NewRegisterScreen extends StatefulWidget {
  String countyId;
  String cityId;
  String countryName;
  String cityName;
  NewRegisterScreen(
      {required this.countyId,
      required this.cityId,
      required this.countryName,
      required this.cityName});
  @override
  State<NewRegisterScreen> createState() => _NewRegisterScreenState();
}

class _NewRegisterScreenState extends State<NewRegisterScreen> {
  var formKey = GlobalKey<FormState>();

  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var phoneController = TextEditingController();
  var addressController = TextEditingController();
  bool securedPassword = true;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => RegisterCubit(),
      child: BlocBuilder<AppCubit, AppStates>(
          builder: (BuildContext context, state) {
        return BlocConsumer<RegisterCubit, RegisterStates>(
          listener: (context, state) async {
            var prefs = await SharedPreferences.getInstance();

            if (state is RegisterErrorState) {
              //print(state.error.toString());
              Constants.showToast(
                  msg: AppCubit.get(context).isArabic
                      ? 'خطأ ف اﻷيميل او الباسورد'
                      : 'Wrong with email or password');
            }
            if (state is CreateUserSuccessState) {
              Constants.showToast(
                  msg: AppCubit.get(context).isArabic
                      ? 'تم تسجيل الدخول بنجاح'
                      : 'logged in successfully');

              prefs.setString('uId', state.uId);
              ///navigate to location

              Navigator.push(context,
                  MaterialPageRoute(builder: (ctx) => LocationScreen()));


            }
            /*
            if (state is CreateUserSuccessState) {

              navigateAndFinish(
                context,
                MainHomeScreen(),
              );
            }

             */
          },
          builder: (context, state) {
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
                            color:AppColors.primary,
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
                                ? 'أدخل معلوماتك لإكمال عملية التسجيل كي تتمكن من  التسوق'
                                : 'Enter your information to register to shop',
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
                                ///name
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
                                        return 'please enter Full name';
                                      }
                                      return null;
                                    },
                                    controller: nameController,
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
                                          ? 'الاسم بالكامل'
                                          : 'Full Name',
                                      hintStyle: const TextStyle(
                                          fontStyle: FontStyle.italic,
                                          color: Colors.black),
                                    ),
                                    keyboardType: TextInputType.name,
                                  ),
                                ),
                                // const SizedBox(
                                //   height: 20.0,
                                // ),

                                // ///phone
                                // Container(
                                //   padding:
                                //       const EdgeInsets.fromLTRB(10, 2, 10, 0),
                                //   decoration: BoxDecoration(
                                //       borderRadius: BorderRadius.circular(15),
                                //       border: Border.all(
                                //         color: Colors.black,
                                //       )),
                                //   child: TextFormField(
                                //     // validator: (text) {
                                //     //   if (text == null || text.trim().isEmpty) {
                                //     //     return 'please enter Phone';
                                //     //   }
                                //     //   return null;
                                //     // },

                                //     controller: phoneController,
                                //     style: const TextStyle(
                                //         color: Colors.black, fontSize: 14),
                                //     decoration: InputDecoration(
                                //       border: InputBorder.none,
                                //       prefixIcon: const Icon(
                                //         IconBroken.Call,
                                //         color: Colors.black,
                                //       ),
                                //       contentPadding: const EdgeInsets.fromLTRB(
                                //           18.0, 10.0, 18.0, 10.0),
                                //       hintText: AppCubit.get(context).isArabic
                                //           ? ' رقم الهاتف \'غير مطلوب\'' 
                                //           : 'Phone Number \'not required\'',
                                //       hintStyle: const TextStyle(
                                //           fontStyle: FontStyle.italic,
                                //           color: Colors.grey),
                                //     ),
                                //     keyboardType: TextInputType.number,
                                //   ),
                                // ),
                                // const SizedBox(
                                //   height: 20.0,
                                // ),

                                // ///address
                                // Container(
                                //   padding:
                                //       const EdgeInsets.fromLTRB(10, 2, 10, 0),
                                //   decoration: BoxDecoration(
                                //       borderRadius: BorderRadius.circular(15),
                                //       border: Border.all(
                                //         color: Colors.black,
                                //       )),
                                //   child: TextFormField(
                                    
                                //     controller: addressController,
                                //     style: const TextStyle(
                                //         color: Colors.black, fontSize: 14),
                                //     decoration: InputDecoration(
                                //       border: InputBorder.none,
                                //       prefixIcon: const Icon(
                                //         IconBroken.Home,
                                //         color: Colors.black,
                                //       ),
                                //       contentPadding: const EdgeInsets.fromLTRB(
                                //           18.0, 10.0, 18.0, 10.0),
                                //       hintText:  AppCubit.get(context).isArabic
                                //           ? ' العنوان \'غير مطلوب\'' 
                                //           : ' Address \'not required\'',
                                //       hintStyle: const TextStyle(
                                //           fontStyle: FontStyle.italic,
                                //           color: Colors.grey),
                                //     ),
                                //     keyboardType: TextInputType.name,
                                //   ),
                                // ),
                                
                                
                                const SizedBox(
                                  height: 20.0,
                                ),
                                //email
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
                                        Icons.email_outlined,
                                        color: Colors.black,
                                      ),
                                      contentPadding: const EdgeInsets.fromLTRB(
                                          18.0, 10.0, 18.0, 10.0),
                                      hintText: AppCubit.get(context).isArabic
                                          ? 'البريد الألكتروني'
                                          : 'Email Address',
                                      hintStyle: const TextStyle(
                                          fontStyle: FontStyle.italic,
                                          color: Colors.black),
                                    ),
                                    keyboardType: TextInputType.emailAddress,
                                  ),
                                ),
                                const SizedBox(
                                  height: 20.0,
                                ),

                                Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(10, 2, 10, 0),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                        color: Colors.black,
                                      )),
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
                                      border: InputBorder.none,
                                      prefixIconConstraints:
                                          const BoxConstraints(minWidth: 24),
                                      prefixIcon: const Padding(
                                        padding: EdgeInsets.only(
                                            left: 10, right: 20.0),
                                        child: Icon(
                                          IconBroken.Lock,
                                          color: Colors.black,
                                          size: 25,
                                        ),
                                      ),
                                      contentPadding: const EdgeInsets.fromLTRB(
                                          18.0, 10.0, 18.0, 10.0),
                                      hintText: AppCubit.get(context).isArabic
                                          ? 'الرقم السري'
                                          : 'Password',
                                      hintStyle: const TextStyle(
                                          color: Colors.black, fontSize: 14),
                                      suffixIcon: InkWell(
                                        onTap: () {
                                          securedPassword = !securedPassword;
                                          setState(() {});
                                        },
                                        child: Icon(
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

                                _isLoading
                                    ? const CircularProgressIndicator()
                                    : Container(
                                        width: double.infinity,
                                        height: 40.0,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10.0,
                                          ),
                                          color: Colors.transparent,
                                        ),
                                        child: state is RegisterLodingState
                                            ? SpinKitThreeBounce(
                                                size: 15,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  return  DecoratedBox(
                                                    decoration: BoxDecoration(
                                                      color: AppColors.primary,
                                                    ),
                                                  );
                                                },
                                              )
                                            : GestureDetector(
                                                onTap: () async {
                                                  if (formKey.currentState!
                                                      .validate()) {
                                                    RegisterCubit.get(context).register(
                                                      fullName: nameController.text,
                                                      email: emailController.text,
                                                      password: passwordController.text,
                                                      phone: phoneController.text,
                                                      address: addressController.text,
                                                      countryId: widget.countyId,
                                                      cityId: widget.cityId,
                                                      cityName: widget.cityName,
                                                      countryName: widget.countryName,
                                                    );
                                                  }
                                                },
                                                child: Container(
                                                  height: 40,
                                                  width: double.infinity,
                                                  margin: const EdgeInsets
                                                      .symmetric(horizontal: 5),
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                      boxShadow: [
                                                        const BoxShadow(
                                                            blurRadius: 4,
                                                            color:
                                                                Colors.black26,
                                                            offset:
                                                                Offset(5, 5))
                                                      ],
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              100),
                                                      gradient:
                                                           LinearGradient(
                                                              colors: [
                                                                AppColors.primary,
                                                            AppColors.primary
                                                          ])),
                                                  child: Text(
                                                      AppCubit.get(context)
                                                              .isArabic
                                                          ? 'انشاء الحساب'
                                                          : 'Create Account',
                                                      style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.bold)),
                                                ),
                                              ),
                                      ),

                                const SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      border: Border(
                                    bottom: BorderSide(
                                        color:AppColors.primary, width: 1),
                                  )),
                                  child: TextButton(
                                    onPressed: () {
                                      navigateAndFinish(context, const LoginScreen());
                                    },
                                    child: Text(
                                      AppCubit.get(context).isArabic
                                          ? 'لدي حساب بالفعل'
                                          : 'I Have Account',
                                      style: kBodyText.copyWith(
                                          color: AppColors.primary, fontSize: 15.0),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 30,
                                ),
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
      }),
    );
  }
}
