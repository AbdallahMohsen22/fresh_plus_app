import 'package:flutter/material.dart';
import 'package:new_fresh_plus/core/utils/media_query_values.dart';
import 'package:new_fresh_plus/database/my_database.dart';
import 'package:new_fresh_plus/presentation/admin_screens/manage_sub_products/show_sub_cat_product_screen.dart';
import '../../../core/utils/app_colors.dart';
import '../../models/models/categories_models/categories_model.dart';
import '../../models/models/categories_models/sub_cat_model.dart';
import '../../models/models/products_models/product_model.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';

class SubCatWidgetForProducts extends StatefulWidget {
  String countryId;
  String cityId;
  Categories category;
  SubCategories subCat;
  SubCatWidgetForProducts({
    required this.subCat,required this.category , required this.countryId,required this.cityId
  });
  @override
  State<SubCatWidgetForProducts> createState() => _SubCatWidgetForProductsState();
}

class _SubCatWidgetForProductsState extends State<SubCatWidgetForProducts> {
  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: (){

        navigateTo(context, ShowAdminSubCatProduct(countryId: widget.countryId, cityId: widget.cityId, categories: widget.category, subCat: widget.subCat,));

      },
      child: SizedBox(
        height: context.height,
        width:150.0,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(

            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Center(
              child: Text(
                '${widget.subCat.arabicName}',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w500
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
    ;
  }
}
