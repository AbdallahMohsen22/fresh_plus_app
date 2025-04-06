import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import '../../../../config/base/dialog_utils.dart';
import '../../../../database/my_database.dart';
import '../../../models/models/categories_models/categories_model.dart';
import '../../../models/models/categories_models/sub_cat_model.dart';

class SubCategoryAdminWidget extends StatefulWidget {
  String countryId;
  String cityId;
  Categories category;
  SubCategories subCat;
  SubCategoryAdminWidget(
      {required this.subCat,
      required this.category,
      required this.countryId,
      required this.cityId});

  @override
  State<SubCategoryAdminWidget> createState() => _SubCategoryAdminWidgetState();
}

class _SubCategoryAdminWidgetState extends State<SubCategoryAdminWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        //navigateTo(context, ShowSubCatAdmin(countyId: widget.countryId, cityId: widget.cityId, category: widget.category,));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: const BorderRadius.all(Radius.circular(20)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  const Spacer(),
                  IconButton(
                      onPressed: () {
                        deleteCat();
                      },
                      icon: const Icon(
                        IconlyBroken.delete,
                      ))
                ],
              ),
              Center(
                child: Text(
                  '${widget.subCat.arabicName}',
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                      fontWeight: FontWeight.w500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void deleteCat() {
    DialogUtils.showMessage(context, 'هل انت متاكد من حذف هذا القسم نهائيا؟',
        posAction: () {
      MyDataBase.deleteSubCategory(
          widget.countryId, widget.cityId, widget.category.id!, widget.subCat);
    }, posActionTitle: 'نعم', negActionTitle: 'لا', negAction: () {});
  }
}
