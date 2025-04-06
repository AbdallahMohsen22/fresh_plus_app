


import '../../../../../../config/base/base.dart';
import '../../../../database/my_database.dart';
import '../../../models/models/categories_models/categories_model.dart';

abstract class HomeNavigator extends BaseNavigator {}
class HomeViewModel extends BaseViewModel<HomeNavigator>{
  List <Categories> rooms=[];
  void loadCategory() async{
    rooms =await MyDataBase.loadCategory('','');
    notifyListeners();
  }
}