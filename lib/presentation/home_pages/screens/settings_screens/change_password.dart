import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:iconly/iconly.dart';
import '../../../../../../core/utils/constants.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../cubit/app_cubit/home_cubit.dart';


class ChangePassword extends StatefulWidget {
  static String routeName = 'Profile';



  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {


  ///********
  var oldPasswordController=TextEditingController();
  var newPasswordController=TextEditingController();
  bool securedPassword=true;
  bool oldSecuredPassword=true;
  var auth =FirebaseAuth.instance;
  var currentUser=FirebaseAuth.instance.currentUser;

  changePassword({email,oldPassword,newPassword})async{
    var cred=EmailAuthProvider.credential(email: email, password: oldPassword);
    await currentUser!.reauthenticateWithCredential(cred).then((value){
      currentUser!.updatePassword(newPassword);
      Constants.showToast(msg: 'Password change Successfully');
    }).catchError((error){
      print(error.toString());
    });
  }
  ///**********


  var formKey=GlobalKey<FormState>();
  var nameController =TextEditingController();
  var emailController =TextEditingController();
  var bioController =TextEditingController();



  @override
  Widget build(BuildContext context) {
    nameController.text=SharedData.user?.fullName??'';
    emailController.text=SharedData.user?.email??'';


    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          AppCubit.get(context).isArabic
              ? 'تغيير الرقم السري'
              : 'Change Password',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [




               Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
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

                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color:Colors.black,
                            )
                        ),
                        padding: const EdgeInsets.fromLTRB(10,2,10,0),

                        child: TextFormField(
                          keyboardType: TextInputType.visiblePassword,

                          validator: (text){
                            if(text==null || text.trim().isEmpty){
                              return 'please enter Password';
                            }
                            if(text.length < 6){
                              return ' Password should be at least 6 chars';

                            }
                            return null;
                          },

                          obscureText: oldSecuredPassword,
                          controller: oldPasswordController,
                          style: TextStyle(color: Colors.black, fontSize: 14),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            prefixIconConstraints: BoxConstraints(minWidth: 24),
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(right: 10),
                              child: Icon(
                                Icons.password,
                                color: Colors.black,
                                size: 20,
                              ),
                            ),
                            contentPadding: const EdgeInsets.fromLTRB(18.0, 10.0, 18.0, 10.0),

                            hintText: 'Old Password',
                            hintStyle: TextStyle(color: Colors.black, fontSize: 14),
                            suffixIcon:InkWell(
                              onTap: (){
                                oldSecuredPassword =! oldSecuredPassword;
                                setState(() {});
                              },
                              child: Icon(
                                  oldSecuredPassword? Icons.visibility:Icons.visibility_off,
                                  color: Colors.black

                              ),
                            ),
                          ),

                        ),
                      ),

                      SizedBox(
                        height: 20,
                      ),

                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color:Colors.black,
                            )
                        ),
                        padding: const EdgeInsets.fromLTRB(10,2,10,0),

                        child: TextFormField(
                          keyboardType: TextInputType.visiblePassword,

                          validator: (text){
                            if(text==null || text.trim().isEmpty){
                              return 'please enter  New Password';
                            }
                            if(text.length < 6){
                              return ' Password should be at least 6 chars';

                            }
                            return null;
                          },

                          obscureText: securedPassword,
                          controller: newPasswordController,
                          style: TextStyle(color: Colors.black, fontSize: 14),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            prefixIconConstraints: BoxConstraints(minWidth: 24),
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(right: 10),
                              child: Icon(
                                Icons.password,
                                color: Colors.black,
                                size: 20,
                              ),
                            ),
                            contentPadding: const EdgeInsets.fromLTRB(18.0, 10.0, 18.0, 10.0),

                            hintText: 'New Password',
                            hintStyle: TextStyle(color: Colors.black, fontSize: 14),
                            suffixIcon:InkWell(
                              onTap: (){
                                securedPassword =! securedPassword;
                                setState(() {});
                              },
                              child: Icon(
                                  securedPassword? Icons.visibility:Icons.visibility_off,
                                  color: Colors.black

                              ),
                            ),
                          ),

                        ),
                      ),

                      SizedBox(
                        height: 20,
                      ),
                      GestureDetector(
                        onTap: () {
                          changePassword(
                            email:SharedData.user!.email ,
                            oldPassword:oldPasswordController.text ,
                            newPassword: newPasswordController.text,
                          );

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
                              gradient: LinearGradient(colors: [AppColors.primary, AppColors.primary])),
                          child: Text(
                              AppLocalizations.of(context)!.change_password_tab,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                      /*
                      ///full name
                      TextFormField(

                        validator: (text){
                          if(text==null || text.trim().isEmpty){
                            return 'please enter Full name';
                          }
                          return null;
                        },
                        controller: nameController,
                        style: const TextStyle(
                            color: Colors.black,
                        ),

                        decoration:  InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: BorderSide(
                              color: Colors.green, // Set the color for the border
                              width: 2.0, // Set the width of the border
                            ),
                          ),
                          labelText: 'Name',
                          labelStyle: TextStyle(
                              color: Colors.green
                          ),
                          prefixIcon: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Icon(
                              FontAwesomeIcons.person,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.name,
                      ),
                      SizedBox(
                        height: 20.0,
                      ),

                      ///user name
                      TextFormField(

                        validator: (text){
                          if(text==null || text.trim().isEmpty){
                            return 'please enter Username';
                          }
                          return null;
                        },

                        controller: userNameController,
                        style: const TextStyle(
                            color: Colors.black
                        ),

                        decoration:  InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: BorderSide(
                              color: Colors.green, // Set the color for the border
                              width: 2.0, // Set the width of the border
                            ),
                          ),

                          labelText: 'Username',
                          labelStyle: TextStyle(
                              color: Colors.green
                          ),
                          prefixIcon: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Icon(
                              FontAwesomeIcons.user,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.text,
                      ),
                      SizedBox(
                        height: 20.0,
                      ),
                      //email
                      TextFormField(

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
                        style: const TextStyle(
                            color: Colors.black
                        ),

                        decoration:  InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: BorderSide(
                              color: Colors.green, // Set the color for the border
                              width: 2.0, // Set the width of the border
                            ),
                          ),

                          labelText: 'Email Address',
                          labelStyle: TextStyle(
                              color: Colors.green
                          ),
                          prefixIcon: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Icon(
                              FontAwesomeIcons.solidEnvelope,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(
                        height: 20.0,
                      ),

                      Container(
                        width: double.infinity,
                        height: 40.0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            10.0,
                          ),
                          color: Colors.blue,
                        ),
                        child: MaterialButton(
                          onPressed: (){
                            updateUser();

                            //updateUser();
                          },
                          child: const Text(
                            'Update',
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                       */

                    ],
                  ),
                ),
              )

            ],
          ),
        ),
      ),

    );
  }









  ///*************************







}
