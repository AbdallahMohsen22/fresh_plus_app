
import '../../../../../../config/base/base.dart';
import '../../../../../../core/utils/constants.dart';


abstract class AddCategoryNavigator extends BaseNavigator {

  void gotoHome();
}
class AddCategoryViewModel extends BaseViewModel<AddCategoryNavigator>{

  void addRoom({required String arabicName ,required String englishName,required String description ,required String catId
    ,required String countryId ,required String cityId})async{
    navigator?.showLoadingDialog(message: 'Creating Category ...');
    try{


      navigator?.hideLoadingDialog();
      navigator?.showMessageDialog('Category Created Successfully',);
      navigator?.gotoHome();
      Constants.showToast(msg: 'تمت الاضافه بنجاح');

    }catch(e){
      navigator?.hideLoadingDialog();
      navigator?.showMessageDialog('Something went wrong ${e.toString()}');
    }
  }
}