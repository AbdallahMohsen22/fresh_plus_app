import 'package:flutter/material.dart';
import 'package:new_fresh_plus/core/utils/media_query_values.dart';
import '../../models/models/categories_models/sub_cat_model.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import 'all_product_in_sub_cat.dart';

class OrderSubCatItem extends StatefulWidget {
  final String countryId;
  var selectedDate;
  final String cityId;
  final String categoryId;
  final SubCategories subCat;
  OrderSubCatItem({
    required this.subCat,required this.categoryId , required this.countryId,required this.cityId,required this.selectedDate
  });
  @override
  State<OrderSubCatItem> createState() => _OrderSubCatItemState();
}

class _OrderSubCatItemState extends State<OrderSubCatItem> {
  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: (){

        navigateTo(context, AdminShowTheSumOfOrdersInSubCat(
          countryId: widget.countryId, cityId: widget.cityId,
          selectedDate: widget.selectedDate, categoryId: widget.categoryId, subCategoryId: widget.subCat.id!,));

      },
      child: SizedBox(
        height: context.height,
        width:150.0,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(

            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Center(
              child: Text(
                '${widget.subCat.arabicName}',
                style: TextStyle(
                    color: Colors.black,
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
    
  }
}
