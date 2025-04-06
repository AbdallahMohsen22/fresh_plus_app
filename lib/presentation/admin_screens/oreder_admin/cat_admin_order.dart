import 'package:flutter/material.dart';
import '../../../core/utils/app_colors.dart';
import '../../models/models/categories_models/categories_model.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import 'all_prod_in_cat.dart';

class CatAdminOrderItem extends StatefulWidget {
  String countryId;
  var selectedDate;
  String cityId;
  Categories category;
  CatAdminOrderItem(this.category,
      {required this.selectedDate,
      required this.countryId,
      required this.cityId});

  @override
  State<CatAdminOrderItem> createState() => _CatAdminOrderItemState();
}

class _CatAdminOrderItemState extends State<CatAdminOrderItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        navigateTo(
            context,
            AdminShowTheSumOfOrdersInCat(
              countryId: widget.countryId,
              cityId: widget.cityId,
              selectedDate: widget.selectedDate,
              categoryId: widget.category.id!,
            ));
      },
      child: Card(
        elevation: 0.5,
        color:AppColors.primary,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Text(
              '${widget.category.arabicName}',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textDirection: TextDirection.rtl,
            ),
          ),
        ),
      ),
    );
  }
}
