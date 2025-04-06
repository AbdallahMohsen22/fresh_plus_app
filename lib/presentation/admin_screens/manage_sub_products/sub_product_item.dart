import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/core/utils/app_strings.dart';
import 'package:new_fresh_plus/database/my_database.dart';
import 'package:new_fresh_plus/presentation/admin_screens/manage_sub_products/update_sub_cat.dart';
import '../../../config/base/dialog_utils.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/constants.dart';
import '../../cubit/app_cubit/home_cubit.dart';
import '../../models/models/categories_models/categories_model.dart';
import '../../models/models/categories_models/sub_cat_model.dart';
import '../../models/models/cities_models/cities_model.dart';
import '../../models/models/countries_model/county_model.dart';
import '../../models/models/popular/popular_model.dart';
import '../../models/models/products_models/product_model.dart';
import '../../models/models/special_offers_model/special_offers_model.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';


class SubProductItemAdmin extends StatefulWidget {
  String countryId;
  String cityId;
  Categories categories;
  SubCategories subCat;
  ProductModel product;
  SubProductItemAdmin({
    required this.countryId,
    required this.cityId,
    required this.product,
    required this.categories,
    required this.subCat,
  });

  @override
  State<SubProductItemAdmin> createState() => _SubProductItemAdminState();
}

class _SubProductItemAdminState extends State<SubProductItemAdmin> {
  void initState() {
    // TODO: implement initState
    super.initState();
    //checkIfLikedOrNot(widget.product.id!);
  }

  @override
  Widget build(BuildContext context) {
    String sourceCollectionPath =
        '${CountriesModel.collectionName}/${widget.countryId}/${CitiesModel.collectionName}/${widget.cityId}/${Categories.collectionName}/${widget.categories.id}/${SubCategories.collectionName}/${widget.subCat.id}/${ProductModel.collectionName}';
    String destinationCollectionPath =
        '${CountriesModel.collectionName}/${widget.countryId}/${CitiesModel.collectionName}/${widget.cityId}/${SpecialOffersModel.collectionName}';

    String destinationPopularCollectionPath =
        '${CountriesModel.collectionName}/${widget.countryId}/${CitiesModel.collectionName}/${widget.cityId}/${PopularModel.collectionName}';


    String destinationAddToMostUseInSubCat=
        '${CountriesModel.collectionName}/${widget.countryId}/${CitiesModel.collectionName}/${widget.cityId}/${Categories.collectionName}/${widget.categories.id}/${SubCategories.collectionName}/${widget.subCat.id}/${AppStrings.addToMostOrderSubCat}';

    void showCustomDialog() {
      showGeneralDialog(
        context: context,
        barrierLabel: "Barrier",
        barrierDismissible: true,
        barrierColor: Colors.black.withOpacity(0.5),
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, __, ___) {
          return Center(
            child: Container(
              height: 50,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(40)),
              child: ElevatedButton(
                  onPressed: () {
                    MyDataBase.copyDocumentWithSameId(sourceCollectionPath,
                        widget.product.id!, destinationPopularCollectionPath);
                    Constants.showToast(msg: 'Added Successfully');
                  },
                  child: Text(
                      'اضف ال ${widget.product.arabicName} الي اﻷكثر استخداما ')),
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

    return InkWell(
      onTap: () {
        /*
        navigateTo(context, EditSubProduct(product: widget.product, categories: widget.categories,
            countryId: widget.countryId, cityId: widget.cityId, subCat: widget.subCat));

         */
      },
      child: Card(
        color: Colors.white,
        elevation: 5.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Center(
          child: Column(
            children: [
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
                      height: 140,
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
                        color: Colors.grey[300]!.withOpacity(0.4),
                        borderRadius:
                        const BorderRadius.all(Radius.circular(10)),
                      ),
                      child:PopupMenuButton(itemBuilder: (BuildContext context) {
                        return [
                          PopupMenuItem(
                            child: Text(
                              widget.product.arabicName!,
                              style: const TextStyle(color: Colors.green),
                            ),
                          ),

                          ///add to Most Order in sub cat
                          PopupMenuItem(
                            child: TextButton(
                              child: const Text(
                                'AddToMostOrderInSubCat',
                                style: TextStyle(color: Colors.black),
                              ),
                              onPressed: () {
                                DialogUtils.showMessage(
                                    context, 'هل تريد الاضافه الي الاكثر استخداما في هذا القسم؟',
                                    negAction: () {},
                                    negActionTitle: 'لا',
                                    posActionTitle: 'نعم', posAction: () {
                                  MyDataBase.copyDocumentWithSameId(
                                      sourceCollectionPath,
                                      widget.product.id!,
                                      destinationAddToMostUseInSubCat);
                                  Navigator.pop(context);
                                  Constants.showToast(msg: 'Added Successfully');
                                });
                              },
                            ),
                          ),

                          ///add to Special Offers And Most Order
                          PopupMenuItem(
                            child: TextButton(
                              child: const Text(
                                'AddToSpecialOffers',
                                style: TextStyle(color: Colors.black),
                              ),
                              onPressed: () {
                                DialogUtils.showMessage(
                                    context, 'هل تريد الاضافه الي العروض المميزه؟',
                                    negAction: () {},
                                    negActionTitle: 'لا',
                                    posActionTitle: 'نعم', posAction: () {
                                  MyDataBase.copyDocumentWithSameId(
                                      sourceCollectionPath,
                                      widget.product.id!,
                                      destinationCollectionPath);
                                  Navigator.pop(context);
                                  Constants.showToast(msg: 'Added Successfully');
                                });
                              },
                            ),
                          ),
                          PopupMenuItem(
                            child: TextButton(
                              child: const Text(
                                'AddToMostOrder',
                                style: TextStyle(color: Colors.black),
                              ),
                              onPressed: () {
                                DialogUtils.showMessage(
                                    context, 'هل تريد الاضافه الي الأكثر طلبا؟',
                                    negAction: () {},
                                    negActionTitle: 'لا',
                                    posActionTitle: 'نعم', posAction: () {
                                  MyDataBase.copyDocumentWithSameId(
                                      sourceCollectionPath,
                                      widget.product.id!,
                                      destinationPopularCollectionPath);
                                  Navigator.pop(context);

                                  Constants.showToast(msg: 'Added Successfully');
                                });
                              },
                            ),
                          ),

                          ///edit
                          PopupMenuItem(
                            child: TextButton(
                              child: const Text(
                                'Edit Item',
                                style: TextStyle(color: Colors.black),
                              ),
                              onPressed: () {
                                DialogUtils.showMessage(
                                    context, 'هل تريد تعديل هذا المنج؟',
                                    negAction: () {},
                                    negActionTitle: 'لا',
                                    posActionTitle: 'نعم', posAction: () {
                                  navigateTo(
                                      context,
                                      EditSubProduct(
                                        product: widget.product,
                                        categories: widget.categories,
                                        countryId: widget.countryId,
                                        cityId: widget.cityId,
                                        subCat: widget.subCat,
                                      ));
                                });
                              },
                            ),
                          ),

                          ///delete from MostOrder in SubCat
                          PopupMenuItem(
                            child: TextButton(
                              child: const Text(
                                'DeleteFromMostOrderInSubCat',
                                style: TextStyle(color: Colors.black),
                              ),
                              onPressed: () {
                                DialogUtils.showMessage(context,
                                    'هل تريد حذف هذا المنج من الأكثر استخداما في هذا القسم؟',
                                    negAction: () {},
                                    negActionTitle: 'لا',
                                    posActionTitle: 'نعم', posAction: () {
                                      MyDataBase.deleteMostOrderInSubCat(
                                          widget.product.id!,
                                          widget.countryId,
                                        widget.cityId,
                                        widget.categories.id!,
                                        widget.subCat.id!
                                      );
                                      Navigator.pop(context);

                                      Constants.showToast(
                                          msg:
                                          'Deleted From SpecialOffers Successfully');
                                    });
                              },
                            ),
                          ),

                          ///delete from Special offers
                          PopupMenuItem(
                            child: TextButton(
                              child: const Text(
                                'DeleteFromSpecialoffers',
                                style: TextStyle(color: Colors.black),
                              ),
                              onPressed: () {
                                DialogUtils.showMessage(context,
                                    'هل تريد حذف هذا المنج من العروض المميزه؟',
                                    negAction: () {},
                                    negActionTitle: 'لا',
                                    posActionTitle: 'نعم', posAction: () {
                                      MyDataBase.deleteSpecialProduct(
                                          widget.product.id!,
                                          widget.countryId,
                                          widget.cityId);
                                      Navigator.pop(context);

                                      Constants.showToast(
                                          msg:
                                          'Deleted From SpecialOffers Successfully');
                                    });
                              },
                            ),
                          ),

                          ///delete from Most Used
                          PopupMenuItem(
                            child: TextButton(
                              child: const Text(
                                'DeleteFromMostUsed',
                                style: TextStyle(color: Colors.black),
                              ),
                              onPressed: () {
                                DialogUtils.showMessage(context,
                                    'هل تريد حذف هذا المنج من الاكثر اسختداما؟',
                                    negAction: () {},
                                    negActionTitle: 'لا',
                                    posActionTitle: 'نعم', posAction: () {
                                      MyDataBase.deletePopularProduct(
                                          widget.product.id!,
                                          widget.countryId,
                                          widget.cityId);
                                      Navigator.pop(context);

                                      Constants.showToast(
                                          msg: 'Deleted From MostOrders Successfully');
                                    });
                              },
                            ),
                          ),

                          ///delete every thing for item
                          PopupMenuItem(
                            child: TextButton(
                              child: const Text(
                                'Delete Item',
                                style: TextStyle(color: Colors.black),
                              ),
                              onPressed: () {
                                DialogUtils.showMessage(
                                    context, 'هل تريد حذف هذا المنج نهائيا؟',
                                    negAction: () {},
                                    negActionTitle: 'لا',
                                    posActionTitle: 'نعم', posAction: () {
                                  MyDataBase.deleteProductSubCat(
                                      widget.countryId,
                                      widget.cityId,
                                      widget.categories.id!,
                                      widget.subCat.id!,
                                      widget.product.id!);
                                  MyDataBase.deleteMostOrderInSubCat(
                                      widget.product.id!,
                                      widget.countryId,
                                      widget.cityId,
                                      widget.categories.id!,
                                      widget.subCat.id!
                                  );
                                  MyDataBase.deleteWishlist(widget.product.id!);
                                  MyDataBase.deleteSpecialProduct(
                                      widget.product.id!,
                                      widget.countryId,
                                      widget.cityId);
                                  MyDataBase.deleteOrderProducts(
                                      widget.product.id!);
                                  MyDataBase.deletePopularProduct(
                                      widget.product.id!,
                                      widget.countryId,
                                      widget.cityId);
                                  Navigator.pop(context);
                                  Constants.showToast(msg: 'Deleted Successfully');
                                });
                              },
                            ),
                          ),
                        ];
                      }),

                    ),
                  ),
                ],
              ),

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
                  ],
                ),
              ),
              ///price
              Padding(
                padding: const EdgeInsets.only(
                    left: 10.0, right: 10.0, top: 10.0, bottom: 3.0),
                child: widget.product.priceDes == ""
                    ? Text(
                  '${widget.product.price} ${widget.product.arabicCoin} ',
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.bold),
                )
                    : Row(
                  children: [
                    Text(
                      '${widget.product.price} ${widget.product.arabicCoin}',
                      style: const TextStyle(
                        fontSize: 15.0,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${widget.product.priceDes} ${widget.product.arabicCoin}',
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
