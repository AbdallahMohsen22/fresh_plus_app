import 'package:flutter/material.dart';

import '../../../../../../core/utils/hex_color.dart';
import '../../../cubit/app_cubit/home_cubit.dart';
import '../../../models/models/categories_models/categories_model.dart';
import '../../screens/main_screens/show_product_screens/show_product.dart';
import '../material_widgets/navigate_widget.dart';


class CategoryWidget extends StatefulWidget {


  final Categories category;
  final int index;
  CategoryWidget(this.category,{required this.index});

  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {

  List colors = [HexColor('#AED6F1'),HexColor('#A3E4D7'),HexColor('#c4a7e7'),HexColor('#FADBD8'),HexColor('#F9E79F'),HexColor('#D6DBDF'),HexColor('#FFBF00'), ];
  @override
  Widget build(BuildContext context) {

    return  InkWell(
      onTap: (){
        navigateTo(context, ShowProduct(widget.category));
      },
      child: Card(
        color: HexColor("#1D8348"),
        //colors[widget.index % colors.length],
        elevation: 2.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),

        child:

        Center(
          child: Text(
            AppCubit.get(context).isArabic?
                '${widget.category.arabicName}':'${widget.category.englishName}',
            style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              fontFamily: "Jannah"
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),


      ),
    );
  }
}
