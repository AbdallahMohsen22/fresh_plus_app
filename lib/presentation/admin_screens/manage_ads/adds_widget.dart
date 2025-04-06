import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import '../../../../../../config/base/dialog_utils.dart';
import '../../../database/my_database.dart';
import '../../models/models/adds_model.dart';
import '../../widget/widgets/material_widgets/default_line_widget.dart';

class AdsWidget extends StatefulWidget {
  AddsModel adds;
  String countyId;
  String cityId;


  AdsWidget({super.key, required this.adds,required this.countyId, required this.cityId});

  @override
  State<AdsWidget> createState() => _AdsWidgetState();
}

class _AdsWidgetState extends State<AdsWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
                widget.adds.arabicName!
            ),
            Spacer(),
            IconButton(onPressed: (){
              DialogUtils.showMessage(context, "هل انت متاكد من حذف هذا الأعلان ؟",
                  posActionTitle: "نعم",
                  posAction:(){
                    MyDataBase.deleteAdds(widget.countyId, widget.cityId, widget.adds.id!);
                  },
                  negActionTitle: 'لا',
                  negAction: (){}
              );
            }, icon: Icon(
                IconlyBold.delete
            ))
          ],
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            image: DecorationImage(
                image: NetworkImage(widget.adds.imageUrl!), fit: BoxFit.fill),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        defaultGreenLine(),
        SizedBox(
          height: 10.0,
        ),
        defaultGreenLine(),
      ],
    );
  }
}
