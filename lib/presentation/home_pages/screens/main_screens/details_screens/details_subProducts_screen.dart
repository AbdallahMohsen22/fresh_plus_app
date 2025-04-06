import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import '../../../../../../../config/base/dialog_utils.dart';
import '../../../../../../../core/utils/constants.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../database/my_database.dart';
import '../../../../auth_screen/login_by_cubit/new_login_screen.dart';
import '../../../../cubit/app_cubit/home_cubit.dart';
import '../../../../cubit/app_cubit/home_states.dart';
import '../../../../models/models/categories_models/categories_model.dart';
import '../../../../models/models/categories_models/sub_cat_model.dart';
import '../../../../models/models/cities_models/cities_model.dart';
import '../../../../models/models/countries_model/county_model.dart';
import '../../../../models/models/my_user.dart';
import '../../../../models/models/order_model/order_model.dart';
import '../../../../models/models/products_models/product_model.dart';
import '../../../../models/models/wishlist_model/wishlist_model.dart';
import '../../../widgets/material_widgets/navigate_widget.dart';


class DetailsSubProductScreen extends StatefulWidget {
  final Categories categories;
  final ProductModel product;
  final SubCategories subCat;
  DetailsSubProductScreen({required this.product,required this.categories,required this.subCat});

  @override
  State<DetailsSubProductScreen> createState() => _DetailsSubProductScreenState();
}

class _DetailsSubProductScreenState extends State<DetailsSubProductScreen> {
  //String sourceCollectionPath = '${CountriesModel.collectionName}/${SharedData.user!.countryId}/${CitiesModel.collectionName}/${SharedData.user!.cityID}/${SpecialOffersModel.collectionName}';
  @override
  Widget build(BuildContext context) {
    String sourceCollectionPath = '${CountriesModel.collectionName}/${SharedData.user?.countryId}/${CitiesModel.collectionName}/${SharedData.user?.cityID}/${Categories.collectionName}/${widget.categories.id}/${SubCategories.collectionName}/${widget.subCat.id}/${ProductModel.collectionName}';
    String destinationCollectionPath = '${MyUser.collectionName}/${SharedData.user?.id}/${WishlistProductModel.collectionName}';
    String destinationCollectionPathAddToBag =
        '${MyUser.collectionName}/${SharedData.user?.id}/${OrderModel.collectionName}';

    //'${MyUser.collectionName}/${SharedData.user!.id}/${AddToBagModel.collectionName}';

    return  BlocConsumer<AppCubit,AppStates>(
      listener: (context,state){},
      builder: (context,state){
        return Scaffold(
          appBar: AppBar(
            title: Text(
              AppCubit.get(context).isArabic
                  ? '${widget.product.arabicName}'
                  : '${widget.product.englishName}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20.0,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            centerTitle: false,
            actions: [
              IconButton(
                  onPressed: () {
                    ///add to wishList
                    SharedData.user?.id != null? {
                      MyDataBase.copyDocumentWithSameId(
                          sourceCollectionPath,
                          widget.product.id!,
                          destinationCollectionPath),
                      Constants.showToast(msg: 'تمت اﻷضافة بنجاح'),
                    }:
                    DialogUtils.showMessage(
                      context,
                      'يرجي تسجيل الدخول كي تتمكن من اضافه هذا المنتج للمفضله',
                      posActionTitle: 'تسجيل الدخول',
                      negActionTitle: 'ليس الان',
                      negAction: (){},
                      posAction: () {
                        navigateAndFinish(context, LoginScreen());
                      },
                    );

                  },
                  icon: const Icon(
                    IconlyLight.heart,
                  )),

            ],
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //if(widget.categories.catId=='fruitsCat')
                ClipRRect(
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(5.0),
                      bottomRight: Radius.circular(5.0)

                  ),
                  child: CachedNetworkImage(
                    imageUrl: widget.product.imageUrl!,
                    fit: BoxFit.fill,
                    height: 350,
                    width: double.infinity,
                    placeholder: (context, url) => const Center(
                      child: Text(
                        'Loading ...',
                        style:
                        TextStyle(color: Colors.green, fontSize: 15.0),
                      ),
                    ),
                    errorWidget: (context, url, error) =>
                    const Icon(Icons.error),
                  ),

                  //Image.network(widget.product.imageUrl)
                ),


                ///**********
                SizedBox(
                  height: 20.0,
                ),
                ///price
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      widget.product.priceDes == ""
                          ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            AppCubit.get(context).isArabic?
                            ' ${widget.product.price} ${widget.product.arabicCoin}':' ${widget.product.price} ${widget.product.englishCoin}',

                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 20,
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                          Spacer(),
                          Text(
                            AppCubit.get(context).isArabic? 'السعر لكل ${widget.product.unit}':'price per ${widget.product.englishUnit}' ,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.0,
                              color:Colors.black,

                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,

                          ),
                        ],
                      )
                          : Row(
                        children: [
                          Text(
                            AppCubit.get(context).isArabic?
                            ' ${widget.product.priceDes} ${widget.product.arabicCoin}':' ${widget.product.priceDes} ${widget.product.englishCoin}',

                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: AppColors.primary,

                                fontSize: 20,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                          SizedBox(
                            width: 10.0,
                          ),

                          Text(
                            '${widget.product.price}',
                            style: new TextStyle(
                              fontSize: 15.0,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),

                          Spacer(),
                          Text(
                            AppCubit.get(context).isArabic? 'السعر لكل ${widget.product.unit}':'price per ${widget.product.englishUnit}' ,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.0,
                              color:Colors.black,

                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,

                          ),

                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10.0,
                ),
                ///Description
                Padding(
                  padding: const EdgeInsets.only(right: 20.0, left: 20.0),
                  child: Text(
                    '${widget.product.description}',
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                      color:Colors.black45,

                    ),
                    maxLines: 10,
                    overflow: TextOverflow.ellipsis,

                  ),

                ),
                SizedBox(
                  height: 10.0,
                ),
                /// add to bag
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: GestureDetector(
                    onTap: () {
                      SharedData.user?.id != null
                          ? DialogUtils.showMessage(context,
                          'هل تريد اضافه المنتج للسله؟',
                          posActionTitle: 'نعم', posAction: () {
                               print(
                                  "widget.product.quantity ${widget.product.quantity}");
                              if ((widget.product.quantity ?? 0) < 1) {
                                Constants.showToast(
                                    msg: AppCubit.get(context).isArabic
                                        ? 'لا يوجد كميه لهذا المنتج ${widget.product.quantity}'
                                        : 'No quantity for this product ${widget.product.quantity}');
                                return;
                              }
                            MyDataBase.copyDocumentWithSameId(
                                sourceCollectionPath,
                                widget.product.id!,
                                destinationCollectionPathAddToBag);
                            Constants.showToast(
                                msg: 'تمت الاضافه بنجاح');
                          }, negActionTitle: 'لا', negAction: () {})
                          : DialogUtils.showMessage(
                        context,
                        'يرجي تسجيل الدخول كي تتمكن من الشراء والاضافه الي السله',
                        posActionTitle: 'تسجيل الدخول',
                        negAction: (){},
                        negActionTitle: 'ليس الان',
                        posAction: () {
                          navigateAndFinish(
                              context, LoginScreen());
                        },
                      );
                    },

                    child: Container(
                      height: 53,
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 30),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                                blurRadius: 4, color: Colors.black26, offset: Offset(5, 5))
                          ],
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(colors: [AppColors.primary,AppColors.primary])),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                              AppCubit.get(context).isArabic?
                              'اضف الي السلة':'Add To Cart' ,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(
                            width: 5.0,
                          ),
                          Icon(
                            IconlyBroken.bag,
                            color: Colors.white,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}