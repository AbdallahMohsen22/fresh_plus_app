import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_fresh_plus/core/spacing.dart';
import '../../../../../../core/utils/hex_color.dart';
import '../../../cubit/app_cubit/home_cubit.dart';
import '../../../cubit/app_cubit/home_states.dart';
import '../../../models/models/products_models/product_model.dart';
import '../../../widget/widgets/material_widgets/navigate_widget.dart';
import '../../screens/main_screens/details_screens/all_details_screens.dart';

class PoPularProductWidget extends StatefulWidget {
  final ProductModel product;
  final int index;

  PoPularProductWidget(this.product, {required this.index});

  @override
  State<PoPularProductWidget> createState() => _ProductItemState();
}

class _ProductItemState extends State<PoPularProductWidget> {
  List colors = [
    HexColor('#AED6F1').withOpacity(0.4),
    HexColor('#A3E4D7').withOpacity(0.4),
    HexColor('#8B89D5').withOpacity(0.4),
    HexColor('#c4a7e7').withOpacity(0.4),
    HexColor('#FADBD8').withOpacity(0.4),
    HexColor('#D6DBDF').withOpacity(0.4),
    HexColor('#7FFFD4').withOpacity(0.4)
  ];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        AppCubit cubit = AppCubit.get(context);
        return Padding(
          padding: const EdgeInsets.all(4.0),
          child: InkWell(
            onTap: () {
               navigateTo(
                      context,
                      DetailMostPopularScreen(
                        product: widget.product,
                      ));

            },
            child:

            Container(
              height: height(context)*0.15,
              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(15.0),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                      bottomLeft: Radius.circular(15),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: widget.product.imageUrl!,
                      fit: BoxFit.fill,
                      width: 95.w,
                      height: height(context)*0.12,
                      placeholder: (context, url) =>  Center(
                        child: Text(
                          'Loading ...',
                          style:
                              TextStyle(color: Colors.green, fontSize: 13.0.sp),
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                  ),
                  SizedBox(
                    height: 5.0.h,
                  ),
                  Text(
                    cubit.isArabic
                        ? '${widget.product.arabicName}'
                        : '${widget.product.englishName}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17.0.sp,
                      color: Colors.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void showCustomDialog() {
    showGeneralDialog(
      context: context,
      barrierLabel: "Barrier",
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 700),
      pageBuilder: (_, __, ___) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              height: 450,
              width: double.infinity,
              //margin: EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0),
                  color: HexColor('D6DBDF')),
              child: DetailSpecialOffersScreen(
                product: widget.product,
              ),
            ),
          ),
        );
      },
      transitionBuilder: (_, anim, __, child) {
        Tween<Offset> tween;
        if (anim.status == AnimationStatus.reverse) {
          tween = Tween(begin: const Offset(-1, 0), end: Offset.zero);
        } else {
          tween = Tween(begin: const Offset(1, 0), end: Offset.zero);
        }

        return SlideTransition(
          position: tween.animate(anim),
          child: FadeTransition(
            opacity: anim,
            child: child,
          ),
        );
      },
    );
  }
}
