import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_fresh_plus/presentation/auth_screen/cubit/register/register_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../config/auth.dart';
import '../../../../../config/new_constants.dart';
import '../../../../../core/utils/constants.dart';
import '../../../../database/my_database.dart';
import '../../../models/models/my_user.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit() : super(RegisterInitialState());
  static RegisterCubit get(context) => BlocProvider.of(context);

  Future<MyUser?> register (

      {
        required String fullName ,required String email ,required String password,
        required String phone,required String address,
        required String countryId,required String cityId,required String cityName,required String countryName
      }
      ) async {
    emit(RegisterLodingState());
    var prefs = await SharedPreferences.getInstance();


    try {
      var credential=await auth.createUserWithEmailAndPassword(
          email: email,
          password: password);
      MyUser newUser=MyUser(
        id:credential.user?.uid ,
        fullName: fullName,
        email: email,
        countryId: countryId,
        cityID: cityId,
        countryName: countryName,
        cityName: cityName,
        phoneNumber: phone,
        address: address,
      );
      var insertedUser = await MyDataBase.insertUser(newUser);

      if (insertedUser != null){
        ///user inserted successfully

        SharedData.user=insertedUser;
        // await SharedPrefServices.saveData(ConstantsText.userId, insertedUser.id);
        // debugPrint("UserId : ${SharedPrefServices.getData(key: ConstantsText.userId)}");
        prefs.setString("id", insertedUser.id!);
        uId=insertedUser.id;
        emit(CreateUserSuccessState(insertedUser.id!));
        //navigator?.gotoHome();

      }else{
        Constants.showToast(msg:'something went be wrong, please try again later.');
        emit(RegisterErrorState('something went be wrong, please try again later.'));

      }
      //navigator?.showMessageDialog(credential.user?.uid ?? '');
    }
    on FirebaseAuthException catch (e) {
      //navigator?.hideLoadingDialog();
      if (e.code == 'weak-password') {
        Constants.showToast(msg:'The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        Constants.showToast(msg:'The account already exists for that email.');
        emit(RegisterErrorState(e.toString()));
      }
    } catch (e) {
      //navigator?.hideLoadingDialog();

      Constants.showToast(msg:'something went be wrong, please try again later.');
      emit(RegisterErrorState(e.toString()));


    }
  }
  ///***********




  IconData suffix = Icons.visibility_outlined;
  bool isPassword = true;

  void changePasswordVisibility() {
    isPassword = !isPassword;

    suffix =
    isPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    emit(RegisterChangePasswordVisibiltyState());
  }
}
