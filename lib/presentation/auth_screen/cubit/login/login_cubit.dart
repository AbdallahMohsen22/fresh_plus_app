import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../config/new_constants.dart';
import '../../../../../core/utils/constants.dart';
import '../../../../config/base/dialog_utils.dart';
import '../../../../database/my_database.dart';
import 'login_states.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialState());
  static LoginCubit get(context) => BlocProvider.of(context);

  void login(context, String email, String password) async {
    emit(LoginLoadingState());

    var auth = FirebaseAuth.instance;

    var prefs = await SharedPreferences.getInstance();
    try {
      //DialogUtils.showLoading(context, 'Loading');
      var credential = await auth.signInWithEmailAndPassword(
          email: email, password: password);

      //var credential2= await auth.signInWithPhoneNumber(phoneNumber);

      //get user from database
      var retrievedUser =
          await MyDataBase.getUserById(credential.user?.uid ?? '');
      DialogUtils.hideLoading(context);
      if (retrievedUser == null) {
        Constants.showErrorDialog(
            context: context,
            msg: 'something went be wrong, please try again later.');
        //emit(LoginErrorState(error.toString()));
      } else {
        SharedData.user = retrievedUser;
        // await SharedPrefServices.saveData(ConstantsText.userId, retrievedUser.id);
        // debugPrint("UserId : ${SharedPrefServices.getData(key: ConstantsText.userId)}");

        prefs.setString("id", retrievedUser.id!);
        uId = retrievedUser.id;
        //navigateAndFinish(context,MainHomeScreen());
        emit(LoginSuccessState(retrievedUser.id!));
      }
    } on FirebaseAuthException catch (e) {
      //DialogUtils.hideLoading(context);
      emit(LoginErrorState(e.toString()));
      //DialogUtils.showMessage(context,'Wrong Username or Password');
    }
  }

  IconData suffix = Icons.visibility_outlined;
  bool isPassword = true;

  void changePasswordVisibility() {
    isPassword = !isPassword;

    suffix =
        isPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    emit(ChangePasswordVisibiltyState());
  }

  Future<void> sendPasswordResetEmail(String email) async {
    emit(LoginLoadingState());
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      emit(PasswordResetSentState());
    } on FirebaseAuthException catch (e) {
      emit(LoginErrorState(e.message ?? 'Failed to send reset email'));
    }
  }
}
