import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_fresh_plus/database/my_database.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../config/auth.dart';
import '../../../../core/utils/constants.dart';
import '../../models/models/my_user.dart';
import 'home_states.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialStates());
  static AppCubit get(context) => BlocProvider.of(context);
  int currentIndex = 0;
  /*
  List<Widget> screens = [
    const NewHome(),
    //const OrderScreen(),
    const WishListScreen(),
    //const ProfileScreen(),
  ];

   */

  void changeIndex(int index) {
    currentIndex = index;
    emit(AppChangeButtonNavBarState());
  }

  MyUser? userModel;

  void getUser() async {
    emit(GetUserLoadingState());
    var retrievedUser = await MyDataBase.getUserById(auth.currentUser?.uid??"");
    SharedData.user = retrievedUser;
  }

  bool isArabic = false;
  void changeAppLanguage({bool? fromShared}) async {
    var prefs = await SharedPreferences.getInstance();
    if (fromShared != null) {
      isArabic = fromShared;
      emit(AppChangeLanguageStates());
    } else {
      isArabic = !isArabic;
      prefs
          .setBool('isEnglish', isArabic

              //CacheHelper.putBoolean(key: 'isEnglish', value: isEnglish
              )
          .then((value) {
        emit(AppChangeLanguageStates());
      });
    }
  }
}
