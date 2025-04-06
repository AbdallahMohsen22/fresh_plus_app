import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_fresh_plus/config/base/dialog_utils.dart';
import 'package:new_fresh_plus/core/spacing.dart';

import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/constants.dart';
import '../../../../../../core/utils/hex_color.dart';

import 'package:http/http.dart' as http;

import '../../../../database/my_database.dart';
import '../../../cubit/app_cubit/home_cubit.dart';
import '../../../cubit/app_cubit/home_states.dart';
import '../../../models/models/cities_models/cities_model.dart';
import '../../../models/models/countries_model/county_model.dart';
import '../../../models/models/my_user.dart';
import '../../../models/models/order_model/order_model.dart';
import '../../../models/models/products_models/product_model.dart';
import '../../../models/models/wishlist_model/wishlist_model.dart';

class OrderProductItem extends StatefulWidget {
  final int index;
  final ProductModel product;
  OrderProductItem(this.product, {required this.index});

  @override
  State<OrderProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<OrderProductItem> {
  List colors = [
    HexColor('#AED6F1').withOpacity(0.4),
    HexColor('#A3E4D7').withOpacity(0.4),
    HexColor('#8B89D5').withOpacity(0.4),
    HexColor('#c4a7e7').withOpacity(0.4),
    HexColor('#FADBD8').withOpacity(0.4),
    HexColor('#D6DBDF').withOpacity(0.4),
    HexColor('#7FFFD4').withOpacity(0.4)
  ];

  String sourceCollectionPath =
      '${MyUser.collectionName}/${SharedData.user!.id}/${OrderModel.collectionName}';
  String destinationCollectionPath =
      '${MyUser.collectionName}/${SharedData.user!.id}/${WishlistProductModel.collectionName}';
  String sourceCollectionPath2 =
      '${MyUser.collectionName}/${SharedData.user!.id}/${OrderModel.collectionName}';

  String destinationCollectionPathAdminOrder =
      '${CountriesModel.collectionName}/${SharedData.user!.countryId}/${CitiesModel.collectionName}/${SharedData.user!.cityID}/${OrderModel.collectionName}';

  Map<String, dynamic>? paymentIntent;


  createPaymentIntent(String amount, String currency) async {
    try {
      Map<String, dynamic> body = {
        'amount': calculateAmount(amount),
        'currency': currency,
        'payment_method_types[]': 'card',
      };
      var SECRET_KEY =
          "sk_test_51NVb8TGWMb7J1QrPtO1DbES1Fd1seyo0DWVVfKSnzkPyHxdH6YvHBBKPclRZBZyZqgWXSQLDkd8eEXf60t1If1Ul00HNO9hGMJ";
      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer $SECRET_KEY',
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: body,
      );
      // ignore: avoid_print
      print('Payment Intent Body->>> ${response.body.toString()}');
      return jsonDecode(response.body.toString());
    } catch (err) {
      // ignore: avoid_print
      print('err charging user: ${err.toString()}');
    }
  }

  calculateAmount(String amount) {
    final calculatedAmout = (int.parse(amount)) * 100;
    return calculatedAmout.toString();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return InkWell(
          onTap: () {},
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Center(
              child: Column(
                children: [
                  Stack(
                    alignment: AlignmentDirectional.topEnd,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(15.0),
                          topLeft: Radius.circular(15.0),
                        ),

                        child: CachedNetworkImage(
                          imageUrl: widget.product.imageUrl!,
                          fit: BoxFit.fill,
                          height: height(context)*0.15,
                          width: double.infinity,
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

                        //Image.network(widget.product.imageUrl)
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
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
                                DialogUtils.showMessage(
                                    context,
                                    AppCubit.get(context).isArabic
                                        ? 'هل انت متاكد من ازاله المنتج من الطلبات ؟'
                                        : 'Do you want to Delete this product From Orders?',
                                    posActionTitle:
                                        AppCubit.get(context).isArabic
                                            ? 'نعم'
                                            : 'yes',
                                    negActionTitle:
                                        AppCubit.get(context).isArabic
                                            ? 'لا'
                                            : 'No', posAction: () {
                                  MyDataBase.deleteOrderProducts(
                                      widget.product.id!);
                                  MyDataBase.deleteAdminOrder(
                                      SharedData.user!.countryId!,
                                      SharedData.user!.cityID!,
                                      widget.product);

                                  ///add to wishList
                                  //MyDataBase.copyDocumentWithSameId(sourceCollectionPath, widget.product.id!, destinationCollectionPath);
                                  Constants.showToast(
                                      msg: AppCubit.get(context).isArabic
                                          ? 'تمت اﻷزالة بنجاح'
                                          : 'Deleted Successfully');
                                }, negAction: () {});
                              },
                              icon:  Icon(
                                Icons.close,
                              color: Colors.black,
                                size: 25,
                              )),
                        ),
                      ),
                    ],
                  ),

                  ///name with price
                  Padding(
                    padding: const EdgeInsets.all(5.0),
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
                              ? ' ${double.parse(widget.product.totalPrice!).toStringAsFixed(2)} ${widget.product.arabicCoin}'
                              : ' ${double.parse(widget.product.totalPrice!).toStringAsFixed(2)} ${widget.product.englishCoin}',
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

                  ///size with unit
                  Text(
                    AppCubit.get(context).isArabic
                        ? '${widget.product.size} \t ${widget.product.unit}'
                        : '${widget.product.size} \t ${widget.product.englishUnit}',
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 5.0,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkResponse(
                          onTap: () {
                            widget.product.englishUnit=='kilogram' ||widget.product.englishUnit=='gram'?
                            setState(() {
                              double.parse(widget.product.size!) <=  double.parse(widget.product.oldSize!)
                                  ? widget.product.size =
                                      "${(double.parse(widget.product.size!) +  double.parse(widget.product.oldSize!)).toStringAsFixed(1)}"
                                  : widget.product.size =
                              "${(double.parse(widget.product.size!) -  double.parse(widget.product.oldSize!)).toStringAsFixed(1)}" ;
                            })
                                :setState(() {
                              double.parse(widget.product.size!) <=  double.parse(widget.product.oldSize!)
                                  ? widget.product.size =
                              '${(double.parse(widget.product.size!) +  double.parse(widget.product.oldSize!))}'
                                  : widget.product.size =
                              '${(double.parse(widget.product.size!) -  double.parse(widget.product.oldSize!))}';
                            });
                            MyDataBase.updateOrder(widget.product,
                                title: widget.product.arabicName!,
                                description: widget.product.description!,
                                price: widget.product.price!,
                                priceDes: widget.product.priceDes!,
                                size: widget.product.size!,
                                dateTime: DateTime.now(),
                                totalPrice: widget.product.priceDes == ""
                                    ?"${double.parse(widget.product.price!)*
                                    double.parse(widget.product.size!)}"
                                    : "${double.parse(widget.product.priceDes!) *
                                    double.parse(widget.product.size!)}",
                                englishUnit: widget.product.englishUnit!,
                                englishCoin: widget.product.englishCoin!,
                                arabicCoin: widget.product.arabicCoin!);
                          },
                          child: Container(
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.remove,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const Spacer(),
                        InkResponse(
                          onTap: () {
                            widget.product.englishUnit=='kilogram' ||widget.product.englishUnit=='gram'?
                            setState(() {
                              widget.product.size ="${(double.parse(widget.product.size!) + double.parse(widget.product.oldSize!)).toStringAsFixed(1)}";

                            }):setState(() {
                              widget.product.size =
                                  widget.product.size ="${double.parse(widget.product.size!) + double.parse(widget.product.oldSize!)}";
                            });
                            MyDataBase.updateOrder(widget.product,
                                title: widget.product.arabicName!,
                                description: widget.product.description!,
                                price: widget.product.price!,
                                priceDes: widget.product.priceDes!,
                                size: widget.product.size!,
                                dateTime: DateTime.now(),
                                totalPrice: widget.product.priceDes == ""
                                    ?"${ double.parse(widget.product.price! )*
                                    double.parse(widget.product.size!)}"
                                    : "${double.parse(widget.product.priceDes!) *
                                    double.parse(widget.product.size!)}",
                                englishUnit: widget.product.englishUnit!,
                                englishCoin: widget.product.englishCoin!,
                                arabicCoin: widget.product.arabicCoin!);
                          },
                          child: Container(
                            width: 35,
                            height: 35,
                            decoration:  BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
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
}
