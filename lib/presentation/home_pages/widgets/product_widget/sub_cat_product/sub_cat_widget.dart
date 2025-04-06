import 'package:flutter/material.dart';
import '../../../../../../../core/utils/hex_color.dart';
import '../../../../cubit/app_cubit/home_cubit.dart';
import '../../../../models/models/categories_models/categories_model.dart';
import '../../../../models/models/categories_models/sub_cat_model.dart';
import '../../../screens/main_screens/show_product_screens/show_product_sub_cat.dart';
import '../../material_widgets/navigate_widget.dart';

class SubCatProductForUser extends StatefulWidget {
  final int index;
  final String countryId;
  final String cityId;
  final Categories category;
  final SubCategories subCat;
  SubCatProductForUser(
      {required this.subCat,
      required this.category,
      required this.countryId,
      required this.cityId,
      required this.index});
  @override
  State<SubCatProductForUser> createState() => _SubCatProductForUserState();
}

class _SubCatProductForUserState extends State<SubCatProductForUser> {
  List colors = [
    HexColor('#AED6F1'),
    HexColor('#A3E4D7'),
    HexColor('#c4a7e7'),
    HexColor('#FADBD8'),
    HexColor('#F9E79F'),
    HexColor('#D6DBDF'),
    HexColor('#FFBF00'),
  ];

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        navigateTo(
            context,
            ShowUserSubCatProduct(
              countryId: widget.countryId,
              cityId: widget.cityId,
              categories: widget.category,
              subCat: widget.subCat,
            ));
      },
      child: SizedBox(
        height: 70.0,
        width: 155.0,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
            height: 70.0,
            decoration: BoxDecoration(
              color:  HexColor("#1D8348"),//colors[widget.index],
              borderRadius: const BorderRadius.all(Radius.circular(20)),
            ),
            child: Center(
              child: Text(
                AppCubit.get(context).isArabic
                    ? '${widget.subCat.arabicName}'
                    : '${widget.subCat.englishName}',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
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
