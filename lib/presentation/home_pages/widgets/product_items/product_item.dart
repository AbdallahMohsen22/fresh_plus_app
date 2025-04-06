import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';

import '../../../../../../config/base/dialog_utils.dart';
import '../../../../../../core/utils/hex_color.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/constants.dart';
import '../../../../database/my_database.dart';
import '../../../auth_screen/login_by_cubit/new_login_screen.dart';
import '../../../cubit/app_cubit/home_cubit.dart';
import '../../../cubit/app_cubit/home_states.dart';
import '../../../models/models/categories_models/categories_model.dart';
import '../../../models/models/cities_models/cities_model.dart';
import '../../../models/models/countries_model/county_model.dart';
import '../../../models/models/my_user.dart';
import '../../../models/models/order_model/order_model.dart';
import '../../../models/models/products_models/product_model.dart';
import '../../../models/models/wishlist_model/wishlist_model.dart';
import '../../screens/main_screens/details_screens/all_details_screens.dart';
import '../material_widgets/navigate_widget.dart';

class ProductItem extends StatefulWidget {
  final int index;
  final Categories categories;
  final ProductModel product;
  ProductItem(this.product, this.categories, {required this.index});

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  void initState() {
    // TODO: implement initState
    super.initState();
  }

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
    String sourceCollectionPath =
        '${CountriesModel.collectionName}/${SharedData.user?.countryId}/${CitiesModel.collectionName}/${SharedData.user?.cityID}/${OrderModel.collectionName}';

    String sourceCollectionPathWishList =
        '${CountriesModel.collectionName}/${SharedData.user?.countryId}/${CitiesModel.collectionName}/${SharedData.user?.cityID}/${Categories.collectionName}/${widget.categories.id}/${ProductModel.collectionName}';
    String destinationCollectionPath =
        '${MyUser.collectionName}/${SharedData.user?.id}/${WishlistProductModel.collectionName}';
    String destinationCollectionPathAddToBag =
        '${MyUser.collectionName}/${SharedData.user?.id}/${OrderModel.collectionName}';

    //'${MyUser.collectionName}/${SharedData.user!.id}/${AddToBagModel.collectionName}';

    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return InkWell(
          onTap: () {
            navigateTo(
                context,
                DetailProductScreen(
                  product: widget.product,
                ));

            ///navigateTo(context, screens);
          },
          child: Card(
            color: Colors.white,
            elevation: 5.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  //if(widget.categories.catId=='fruitsCat')
                  Stack(
                    alignment: AlignmentDirectional.topEnd,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: widget.product.imageUrl!,
                          height: 130,
                          width: double.infinity,
                          fit: BoxFit.fill,
                          placeholder: (context, url) => const Center(
                            child: Text(
                              'Loading ...',
                              style: TextStyle(
                                  color: Colors.green, fontSize: 15.0),
                            ),
                          ),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 40.0,
                          width: 40.0,
                          decoration: BoxDecoration(
                            color: Colors.grey[500]!.withOpacity(0.4),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10)),
                          ),
                          child: IconButton(
                              onPressed: () {
                                ///add to wishList
                                SharedData.user?.id != null
                                    ? {
                                        MyDataBase.copyDocumentWithSameId(
                                            sourceCollectionPathWishList,
                                            widget.product.id!,
                                            destinationCollectionPath),
                                        Constants.showToast(
                                            msg: AppCubit.get(context).isArabic
                                                ? 'تمت اﻷضافة بنجاح'
                                                : 'Added Successfully'),
                                      }
                                    : DialogUtils.showMessage(
                                        context,
                                        'يرجي تسجيل الدخول كي تتمكن من اضافه هذا المنتج للمفضله هذا المنتج',
                                        posActionTitle: 'تسجيل الدخول',
                                        negActionTitle: 'ليس الان',
                                        negAction: () {},
                                        posAction: () {
                                          navigateAndFinish(
                                              context, LoginScreen());
                                        },
                                      );

                                //addToWishlist();
                              },
                              icon: Icon(
                                IconlyBroken.heart,
                                color: icColor,
                              )),
                        ),
                      ),
                    ],
                  ),

                  ///name with price
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 10.0, top: 10.0, bottom: 3.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppCubit.get(context).isArabic
                                ? '${widget.product.arabicName}'
                                : '${widget.product.englishName}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18.0,
                              color: Colors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          AppCubit.get(context).isArabic
                              ? ' ${widget.product.totalPrice} ${widget.product.arabicCoin}'
                              : ' ${widget.product.totalPrice} ${widget.product.englishCoin}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),

                  ///size with unit
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkResponse(
                          onTap: () {
                            SharedData.user?.id != null
                                ? {
                                    widget.product.englishUnit == 'kilogram' ||
                                            widget.product.englishUnit == 'gram'
                                        ? setState(() {
                                            double.parse(
                                                        widget.product.size!) <=
                                                    double.parse(
                                                        widget.product.oldSize!)
                                                ? widget.product.size =
                                                    "${(double.parse(widget.product.size!) + double.parse(widget.product.oldSize!)).toStringAsFixed(1)}"
                                                : widget.product.size =
                                                    "${(double.parse(widget.product.size!) - double.parse(widget.product.oldSize!)).toStringAsFixed(1)}";
                                          })
                                        : setState(() {
                                            double.parse(
                                                        widget.product.size!) <=
                                                    double.parse(
                                                        widget.product.oldSize!)
                                                ? widget.product.size =
                                                    "${(double.parse(widget.product.size!) + double.parse(widget.product.oldSize!))}"
                                                : widget.product.size =
                                                    "${(double.parse(widget.product.size!) - double.parse(widget.product.oldSize!))}";
                                          }),
                                  }
                                : DialogUtils.showMessage(
                                    context,
                                    'يرجي تسجيل الدخول كي تتمكن من رؤيه هذا المنتج',
                                    posActionTitle: 'تسجيل الدخول',
                                    negActionTitle: 'ليس الان',
                                    negAction: () {},
                                    posAction: () {
                                      navigateAndFinish(context, LoginScreen());
                                    },
                                  );
                          },
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.remove,
                              color: Colors.white,
                              size: 20.0,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10.0,
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              AppCubit.get(context).isArabic
                                  ? '${widget.product.size} ${widget.product.unit}'
                                  : '${widget.product.size} ${widget.product.englishUnit}',
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: const TextStyle(
                                  fontSize: 14.5, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10.0,
                        ),
                        InkResponse(
                          onTap: () {
                            SharedData.user?.id != null
                                ? {
                                    widget.product.englishUnit == 'kilogram' ||
                                            widget.product.englishUnit == 'gram'
                                        ? setState(() {
                                            widget.product.size =
                                                "${(double.parse(widget.product.size!) + double.parse(widget.product.oldSize!)).toStringAsFixed(1)}";
                                          })
                                        : setState(() {
                                            widget.product.size =
                                                "${(double.parse(widget.product.size!) + double.parse(widget.product.oldSize!))}";
                                          }),
                                    /*
                              MyDataBase.updateOrder(widget.product,
                                  title: widget.product.arabicName!,
                                  description: widget.product.description!,
                                  price: widget.product.price!,
                                  priceDes: widget.product.priceDes!,
                                  size: widget.product.size!,
                                  dateTime: DateTime.now(),
                                  totalPrice: widget.product.priceDes == ""
                                      ? double.parse(widget.product.price!) *
                                      widget.product.size!
                                      : double.parse(widget.product.priceDes!) *
                                      widget.product.size!,
                                  englishUnit: widget.product.englishUnit!,
                                  englishCoin: widget.product.englishCoin!,
                                  arabicCoin: widget.product.arabicCoin!),

                               */
                                  }
                                : DialogUtils.showMessage(
                                    context,
                                    'يرجي تسجيل الدخول كي تتمكن من رؤيه هذا المنتج',
                                    posActionTitle: 'تسجيل الدخول',
                                    negActionTitle: 'ليس الان',
                                    negAction: () {},
                                    posAction: () {
                                      navigateAndFinish(context, LoginScreen());
                                    },
                                  );
                          },
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),

                  ///Add to Cart
                  InkWell(
                    onTap: widget.product.quantity==0?null: (){
                      print(widget.product.quantity);
                      print(double.parse(widget.product.size!));
                      if ((widget.product.quantity ?? 0) <
                          double.parse(widget.product.size!)) {
                        Constants.showToast(
                            msg: AppCubit.get(context).isArabic
                                ? 'لا يوجد كميه لهذا المنتج ${widget.product.quantity}'
                                : 'No quantity for this product ${widget.product.quantity}');
                        return;
                      }
                      

                      SharedData.user?.id != null
                          ? {
                              MyDataBase.updateOrder(widget.product,
                                  title: widget.product.arabicName!,
                                  description: widget.product.description!,
                                  price: widget.product.price!,
                                  priceDes: widget.product.priceDes!,
                                  size: widget.product.size!,
                                  dateTime: DateTime.now(),
                                  totalPrice: widget.product.priceDes == ""
                                      ? "${double.parse(widget.product.price!) * double.parse(widget.product.size!)}"
                                      : "${double.parse(widget.product.priceDes!) * double.parse(widget.product.size!)}",
                                  englishUnit: widget.product.englishUnit!,
                                  englishCoin: widget.product.englishCoin!,
                                  arabicCoin: widget.product.arabicCoin!),
                              MyDataBase.copyDocumentWithSameId(
                                  sourceCollectionPath,
                                  widget.product.id!,
                                  destinationCollectionPathAddToBag),
                              Constants.showToast(
                                  msg: AppCubit.get(context).isArabic
                                      ? 'تمت الاضافه بنجاح'
                                      : 'Added Successfully'),
                            }
                          : DialogUtils.showMessage(
                              context,
                              'يرجي تسجيل الدخول كي تتمكن من الشراء والاضافه الي الحقيبه',
                              posActionTitle: 'تسجيل الدخول',
                              negActionTitle: 'ليس الان',
                              negAction: () {},
                              posAction: () {
                                navigateAndFinish(context, LoginScreen());
                              },
                            );
                    },
                    child: Container(
                      height: 50.0,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color:widget.product.quantity==0?Colors.redAccent: AppColors
                            .primary, //colors[widget.index%colors.length],

                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.product.quantity==0?
                            AppCubit.get(context).isArabic
                                ? "المنتج غير متاح"
                                : "product is not Available":
                                AppCubit.get(context).isArabic
                                ? 'أضف الي السله'
                                : 'Add To Cart',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 16.0),
                          ),
                          const SizedBox(
                            width: 10.0,
                          ),
                          const Icon(
                            Icons.shopping_cart,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Color icColor = Colors.black;

  IconData? icon;
  bool isLiked = false;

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
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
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
