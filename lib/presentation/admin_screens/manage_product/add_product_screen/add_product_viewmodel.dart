
import 'package:new_fresh_plus/core/utils/date_utils.dart';

import '../../../../../../../config/base/base.dart';
import '../../../../database/my_database.dart';
import '../../../models/models/products_models/product_model.dart';

abstract class AddProductNavigator extends BaseNavigator {
  void gotoHome();
}

class AddProductViewModel extends BaseViewModel<AddProductNavigator> {
  void addProduct(String catId, String arabicMame, String englishName,String description,
      String productId, String imageUrl, String price, String priceDes,
      String unit,
      {required String categoryId,required String countryId, required String cityId}) async {
    navigator?.showLoadingDialog(message: 'انتظر من فضلك ...');
    try {
      var res = await MyDataBase.insertProduct(
          countryId,
          cityId,
          catId,
          ProductModel(
              arabicName: arabicMame,
              englishName: englishName,
              description: description,
              catId: productId,
              imageUrl: imageUrl,
              price: price,
              priceDes: priceDes,
              size: "1",
              dateTime: DateTime.now().extractDateOnly(),
              unit: unit,
            categoryId: categoryId, subCategoryId: '',


            //userName: SharedData.user!.fullName, dateTime:DateTime.now().subtract(const Duration(days: 365)), address: '', phone: SharedData.user!.phoneNumber,

          ));

      navigator?.hideLoadingDialog();
      navigator?.showMessageDialog(
        'تمت اﻷضافة بنجاح',
      );
    } catch (e) {
      navigator?.hideLoadingDialog();
      navigator?.showMessageDialog('Something went wrong ${e.toString()}');
    }
  }

  void addSpecialProduct(String title, String description, String productId,
      String imageUrl, String price, String priceDes,
      {required String categoryId,required String countryId, required String cityId}) async {
    try {
      var res = await MyDataBase.insertSpecialProduct(
          countryId,
          cityId,
          ProductModel(
            arabicName: title,
            description: description,
            catId: productId,
            imageUrl: imageUrl,
            price: price,
            priceDes: priceDes,
            size: "1", dateTime: DateTime.now().extractDateOnly(),
            categoryId: categoryId, subCategoryId: '',

          ));
    } catch (e) {
      navigator?.hideLoadingDialog();
      navigator?.showMessageDialog('Something went wrong ${e.toString()}');
    }
  }
}
