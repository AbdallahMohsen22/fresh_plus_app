import 'package:flutter/material.dart';
import 'package:new_fresh_plus/database/my_database.dart';
import 'package:new_fresh_plus/presentation/admin_screens/manage_category/sub_category/sub_cat_screen_admin.dart';
import '../../../config/base/dialog_utils.dart';
import '../../../core/utils/icon_brocken.dart';
import '../../models/models/categories_models/categories_model.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';

class CategoryAdminWidget extends StatefulWidget {
  String countryId;
  String cityId;
  Categories category;
  CategoryAdminWidget(
      {required this.category, required this.countryId, required this.cityId});

  @override
  State<CategoryAdminWidget> createState() => _CategoryAdminWidgetState();
}

class _CategoryAdminWidgetState extends State<CategoryAdminWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        navigateTo(
            context,
            ShowSubCatAdmin(
              countyId: widget.countryId,
              cityId: widget.cityId,
              category: widget.category,
            ));
      },
      child: Container(
        child: Card(
          elevation: 0.5,
          color: Colors.grey[200],
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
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
                          IconBroken.Delete,
                        ))
                  ],
                ),

/**

                Expanded(
                  child: Image.asset(
                    'assets/images/categories_images/${widget.category.catId}.png',
                    fit: BoxFit.cover,
                    width: 100,
                    height: 80,
                  ),
                ),
    **/
                const SizedBox(
                  height: 8.0,
                ),
                Text(
                  '${widget.category.arabicName}',
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                      fontWeight: FontWeight.w500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void deleteCat() {
    DialogUtils.showMessage(context, 'هل انت متاكد من حذف هذا القسم نهائيا؟',
        posAction: () {
      MyDataBase.deleteCategory(
          widget.countryId, widget.cityId, widget.category.id!);
    }, posActionTitle: 'نعم', negActionTitle: 'لا', negAction: () {});
  }
}
