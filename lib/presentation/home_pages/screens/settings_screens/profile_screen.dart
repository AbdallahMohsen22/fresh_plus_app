import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';


import '../../../../../../core/utils/icon_brocken.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/constants.dart';
import '../../../../database/my_database.dart';
import '../../../cubit/app_cubit/home_cubit.dart';
import '../../../cubit/app_cubit/home_states.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  var formKey=GlobalKey<FormState>();
  var nameController =TextEditingController();
  var emailController =TextEditingController();
  var phoneController=TextEditingController();
  var addressController=TextEditingController();

  var bioController =TextEditingController();

  @override
  Widget build(BuildContext context) {

    nameController.text=SharedData.user?.fullName??'';
    emailController.text=SharedData.user?.email??'';
    addressController.text=SharedData.user?.address??'';
    phoneController.text=SharedData.user?.phoneNumber??'';

    return BlocConsumer<AppCubit,AppStates>(
        listener: (context,state){},
        builder: (context,state){
      return Scaffold(
        appBar: AppBar(
          title: Text(
            AppCubit.get(context).isArabic?'الصفحه الشخصيه':'Profile',
            style: TextStyle(
              fontSize: 20.0,fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: false,
        ),
        body:Container(
          height: double.infinity,
          width: double.infinity,
          alignment: Alignment.center,
          color: Colors.transparent,
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: SafeArea(
              child: Form(
                key: formKey,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(

                    children: [

                      SizedBox(
                        width: 200,
                        child: Center(
                          child: Image.asset(
                            'assets/images/logo.png',
                            fit: BoxFit.contain,

                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            IconlyBold.location,
                            size: 25.0,
                            color: Colors.green,
                          ),
                          SizedBox(width: 10.0,),
                          Text(
                            '${SharedData.user?.countryName} - ${SharedData.user?.cityName} - ${SharedData.user?.address}',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 17.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 20.0,
                            ),
                            ///name
                            Container(
                              padding: const EdgeInsets.fromLTRB(10,2,10,0),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color:Colors.black,
                                  )
                              ),
                              child: TextFormField(

                                validator: (text){
                                  if(text==null || text.trim().isEmpty){
                                    return 'please enter Full name';
                                  }
                                  return null;
                                },
                                controller: nameController,
                                style: TextStyle(color: Colors.black, fontSize: 14),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  prefixIcon: const Icon(
                                    IconBroken.User,
                                    color:Colors.black ,
                                  ),

                                  contentPadding: const EdgeInsets.fromLTRB(18.0, 10.0, 18.0, 10.0),
                                  hintText:
                                  AppCubit.get(context).isArabic?'الاسم بالكامل': 'Full Name',
                                  labelText:
                                  AppCubit.get(context).isArabic?'الاسم بالكامل': 'Full Name',
                                  labelStyle: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black
                                  ),
                                  hintStyle: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black
                                  ),


                                ),
                                keyboardType: TextInputType.name,
                              ),
                            ),


                            SizedBox(
                              height: 20.0,
                            ),

                            Container(
                              padding: const EdgeInsets.fromLTRB(10,2,10,0),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color:Colors.black,
                                  )
                              ),
                              child: TextFormField(

                                validator: (text){
                                  if(text==null || text.trim().isEmpty){
                                    return 'please enter Phone';
                                  }
                                  return null;
                                },
                                controller: phoneController,
                                style: TextStyle(color: Colors.black, fontSize: 14),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  prefixIcon: const Icon(
                                    IconBroken.Call,
                                    color:Colors.black ,
                                  ),

                                  contentPadding: const EdgeInsets.fromLTRB(18.0, 10.0, 18.0, 10.0),
                                  hintText:AppCubit.get(context).isArabic?"رقم الهاتف": 'Phone Number',
                                  labelText: AppCubit.get(context).isArabic?"رقم الهاتف": 'Phone Number',
                                  labelStyle: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black
                                  ),
                                  hintStyle: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black
                                  ),


                                ),
                                keyboardType: TextInputType.name,
                              ),
                            ),
                            SizedBox(
                              height: 20.0,
                            ),

                            ///address
                            Container(
                              padding: const EdgeInsets.fromLTRB(10,2,10,0),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color:Colors.black,
                                  )
                              ),
                              child: TextFormField(

                                validator: (text){
                                  if(text==null || text.trim().isEmpty){
                                    return 'please enter Address';
                                  }
                                  return null;
                                },
                                controller: addressController,
                                style: TextStyle(color: Colors.black, fontSize: 14),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  prefixIcon: const Icon(
                                    IconBroken.Home,
                                    color:Colors.black ,
                                  ),

                                  contentPadding: const EdgeInsets.fromLTRB(18.0, 10.0, 18.0, 10.0),
                                  hintText:
                                  AppCubit.get(context).isArabic?"عنوانك بداخل المدينه": 'Address in your town',
                                  labelText:
                                  AppCubit.get(context).isArabic?"عنوانك بداخل المدينه": 'Address in your town',

                                  labelStyle: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black
                                  ),
                                  hintStyle: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black
                                  ),


                                ),
                                keyboardType: TextInputType.name,
                              ),
                            ),
                            SizedBox(
                              height: 20.0,
                            ),
                            //email
                            Container(
                              padding: const EdgeInsets.fromLTRB(10,2,10,0),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color:Colors.black,
                                  )
                              ),
                              child: TextFormField(

                                validator: (text){
                                  if(text==null || text.trim().isEmpty){
                                    return 'please enter Email Address';
                                  }

                                  if(!ValidationUtils.isValidEmail(text)){
                                    return 'please enter a valid email';
                                  }
                                  return null;
                                },

                                controller: emailController,
                                style: TextStyle(color: Colors.black, fontSize: 14),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  prefixIcon: const Icon(
                                    Icons.email_outlined,
                                    color:Colors.black ,
                                  ),

                                  contentPadding: const EdgeInsets.fromLTRB(18.0, 10.0, 18.0, 10.0),
                                  hintText:
                                  AppCubit.get(context).isArabic? "البريد الالكتروني":'EmailAddress ',
                                  labelText:
                                  AppCubit.get(context).isArabic? "البريد الالكتروني":'EmailAddress ',
                                  labelStyle: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black
                                  ),
                                  hintStyle: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black
                                  ),


                                ),
                                keyboardType: TextInputType.emailAddress,
                              ),
                            ),
                            SizedBox(
                              height: 20.0,
                            ),


                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20.0),
                              child: GestureDetector(
                                onTap: () {
                                  updateUser();

                                },
                                child: Container(
                                  height: 53,
                                  width: double.infinity,
                                  margin: EdgeInsets.symmetric(horizontal: 30),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                            blurRadius: 4, color: Colors.black26, offset: Offset(5, 5))
                                      ],
                                      borderRadius: BorderRadius.circular(100),
                                      gradient: LinearGradient(colors: [AppColors.primary,AppColors.primary])),
                                  child: Text(
                                      AppCubit.get(context).isArabic?
                                      'تحديث':'Update' ,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                            ),

                            SizedBox(
                              height: 20,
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
        ),
      );}
    );
  }
  void updateUser() async {

    //step 1 >> Validator
    if (formKey.currentState?.validate()==false){
      return ;
    }

    //step 2 >> add database



    Constants.showErrorDialog(context: context, msg: 'Loading...');
    try{
      await MyDataBase.updateUserClass(
        SharedData.user!,fullName: nameController.text, phoneNumber: phoneController.text, email: emailController.text,
          address:addressController.text, lat: SharedData.user!.latitude, long: SharedData.user!.longitude,
      );
      Navigator.pop(context);
      Constants.showToast(msg: 'Profile Update successfully');
    }catch(e){
      Navigator.pop(context);
      Constants.showErrorDialog(context: context, msg:' Update Profile Error');

    }

  }

}
