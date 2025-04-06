abstract class AppStates{}
class AppInitialStates extends AppStates{}
class AppChangeButtonNavBarState extends AppStates{}
class AppChangeModeStates extends AppStates{}

class AppChangeLanguageStates extends AppStates{}


class AppChangeSwitchStates extends AppStates{}
class AppChangeColorIconStates extends AppStates{}
class ChangeHeartState extends AppStates{}
class GetUserLoadingState extends AppStates{}
class GetUserSuccessState extends AppStates{}
class GetUserErrorState extends AppStates{
  final String error;

  GetUserErrorState(this.error);
}

class UserUpdateLoadingState extends AppStates{}

class UserUpdateErrorState extends AppStates{}