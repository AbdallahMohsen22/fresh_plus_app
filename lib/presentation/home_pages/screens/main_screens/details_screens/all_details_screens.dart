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
import '../../../../models/models/cities_models/cities_model.dart';
import '../../../../models/models/countries_model/county_model.dart';
import '../../../../models/models/my_user.dart';
import '../../../../models/models/order_model/order_model.dart';
import '../../../../models/models/popular/popular_model.dart';
import '../../../../models/models/products_models/product_model.dart';
import '../../../../models/models/special_offers_model/special_offers_model.dart';
import '../../../../models/models/wishlist_model/wishlist_model.dart';
import '../../../widgets/material_widgets/navigate_widget.dart';

class DetailSpecialOffersScreen extends StatefulWidget {
  final ProductModel product;
  DetailSpecialOffersScreen({required this.product});

  @override
  State<DetailSpecialOffersScreen> createState() =>
      _DetailSpecialOffersScreenState();
}

class _DetailSpecialOffersScreenState extends State<DetailSpecialOffersScreen> {
  //String sourceCollectionPath = '${CountriesModel.collectionName}/${SharedData.user!.countryId}/${CitiesModel.collectionName}/${SharedData.user!.cityID}/${SpecialOffersModel.collectionName}';
  @override
  Widget build(BuildContext context) {
    String sourceCollectionPath =
        '${CountriesModel.collectionName}/${SharedData.user?.countryId}/${CitiesModel.collectionName}/${SharedData.user?.cityID}/${SpecialOffersModel.collectionName}';
    String destinationCollectionPath =
        '${MyUser.collectionName}/${SharedData.user?.id}/${WishlistProductModel.collectionName}';
    String destinationCollectionPathAddToBag =
        '${MyUser.collectionName}/${SharedData.user?.id}/${OrderModel.collectionName}';

    //'${MyUser.collectionName}/${SharedData.user!.id}/${AddToBagModel.collectionName}';

    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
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
                  icon:  Icon(
                    IconlyLight.heart,
                  )),

            ],
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //if(widget.categories.catId=='fruitsCat')
                ClipRRect(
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
                const SizedBox(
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
                                  AppCubit.get(context).isArabic
                                      ? ' ${widget.product.price} ${widget.product.arabicCoin}'
                                      : ' ${widget.product.price} ${widget.product.englishCoin}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? 'السعر لكل ${widget.product.unit}'
                                      : 'price per ${widget.product.englishUnit}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            )
                          : Row(
                              children: [
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? ' ${widget.product.priceDes} ${widget.product.arabicCoin}'
                                      : ' ${widget.product.priceDes} ${widget.product.englishCoin}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style:  TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  width: 10.0,
                                ),
                                Text(
                                  '${widget.product.price}',
                                  style: const TextStyle(
                                    fontSize: 15.0,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? 'السعر لكل ${widget.product.unit}'
                                      : 'price per ${widget.product.englishUnit}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
                const SizedBox(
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
                      color: Colors.black45,
                    ),
                    maxLines: 10,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),

                /// add to bag
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: GestureDetector(
                    onTap: widget.product.quantity==0?null:() {
                      SharedData.user?.id != null
                          ? DialogUtils.showMessage(
                              context, 'هل تريد اضافه المنتج للسله؟',
                              posActionTitle: 'نعم', posAction: () {
                                          if ((widget.product.quantity ?? 0) <
                                  double.parse(widget.product.size!)) {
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
                              Constants.showToast(msg: 'تمت الاضافه بنجاح');
                            }, negActionTitle: 'لا', negAction: () {})
                          : DialogUtils.showMessage(
                              context,
                              'يرجي تسجيل الدخول كي تتمكن من الشراء والاضافه الي الحقيبه',
                              posActionTitle: 'تسجيل الدخول',
                              negAction: (){},
                              negActionTitle: 'ليس الان',
                              posAction: () {
                                navigateAndFinish(context, LoginScreen());
                              },
                            );
                    },
                    child: Container(
                      height: 53,
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 30),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          boxShadow: const [
                            BoxShadow(
                                blurRadius: 4,
                                color: Colors.black26,
                                offset: Offset(5, 5))
                          ],
                          borderRadius: BorderRadius.circular(20),
                          gradient:  LinearGradient(
                              colors: widget.product.quantity == 0
                                  ? [Colors.redAccent, Colors.redAccent]
                                  : [AppColors.primary, AppColors.primary])),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                                    widget.product.quantity == 0
                                  ? AppCubit.get(context).isArabic
                                      ? "المنتج غير متاح"
                                      : "product is not Available"
                                  : AppCubit.get(context).isArabic
                                      ? 'أضف الي السله'
                                      : 'Add To Cart',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(
                            width: 5.0,
                          ),
                          const Icon(
                            Icons.shopping_cart_rounded,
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

///details populal

class DetailMostPopularScreen extends StatefulWidget {
  final ProductModel product;
  DetailMostPopularScreen({required this.product});

  @override
  State<DetailMostPopularScreen> createState() =>
      _DetailsMostPopularScreenState();
}

class _DetailsMostPopularScreenState extends State<DetailMostPopularScreen> {
  //String sourceCollectionPath = '${CountriesModel.collectionName}/${SharedData.user!.countryId}/${CitiesModel.collectionName}/${SharedData.user!.cityID}/${SpecialOffersModel.collectionName}';
  @override
  Widget build(BuildContext context) {
    String sourceCollectionPath =
        '${CountriesModel.collectionName}/${SharedData.user?.countryId}/${CitiesModel.collectionName}/${SharedData.user?.cityID}/${PopularModel.collectionName}';
    String destinationCollectionPath =
        '${MyUser.collectionName}/${SharedData.user?.id}/${WishlistProductModel.collectionName}';
    String destinationCollectionPathAddToBag =
        '${MyUser.collectionName}/${SharedData.user?.id}/${OrderModel.collectionName}';

    //'${MyUser.collectionName}/${SharedData.user!.id}/${AddToBagModel.collectionName}';

    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //if(widget.categories.catId=='fruitsCat')
                ClipRRect(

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
                const SizedBox(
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
                                  AppCubit.get(context).isArabic
                                      ? ' ${widget.product.price} ${widget.product.arabicCoin}'
                                      : ' ${widget.product.price} ${widget.product.englishCoin}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style:  TextStyle(
                                      fontSize: 20,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? 'السعر لكل ${widget.product.unit}'
                                      : 'price per ${widget.product.englishUnit}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            )
                          : Row(
                              children: [
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? ' ${widget.product.priceDes} ${widget.product.arabicCoin}'
                                      : ' ${widget.product.priceDes} ${widget.product.englishCoin}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style:  TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  width: 10.0,
                                ),
                                Text(
                                  '${widget.product.price}',
                                  style: const TextStyle(
                                    fontSize: 15.0,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? 'السعر لكل ${widget.product.unit}'
                                      : 'price per ${widget.product.englishUnit}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
                const SizedBox(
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
                      color: Colors.black45,
                    ),
                    maxLines: 10,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),

                /// add to bag
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: GestureDetector(
                    onTap: widget.product.quantity==0?null:() {
                      SharedData.user?.id != null
                          ? DialogUtils.showMessage(
                              context, 'هل تريد اضافه المنتج للسله؟',
                              posActionTitle: 'نعم', posAction: () {
                                          if ((widget.product.quantity ?? 0) <
                                  double.parse(widget.product.size!)) {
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
                              Constants.showToast(msg: 'تمت الاضافه بنجاح');
                            }, negActionTitle: 'لا', negAction: () {})
                          : DialogUtils.showMessage(
                              context,
                              'يرجي تسجيل الدخول كي تتمكن من الشراء والاضافه الي السله',
                              posActionTitle: 'تسجيل الدخول',
                              posAction: () {
                                navigateAndFinish(context, LoginScreen());
                              },
                          negActionTitle: 'ليس الان',
                        negAction: (){}
                            );
                    },
                    child: Container(
                      height: 53,
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 30),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          boxShadow: const [
                            BoxShadow(
                                blurRadius: 4,
                                color: Colors.black26,
                                offset: Offset(5, 5))
                          ],
                          borderRadius: BorderRadius.circular(20),
                          gradient:  LinearGradient(
                              colors:widget.product.quantity==0?[Colors.redAccent,Colors.redAccent]: [ AppColors.primary, AppColors.primary])),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                                  widget.product.quantity == 0
                                  ? AppCubit.get(context).isArabic
                                      ? "المنتج غير متاح"
                                      : "product is not Available"
                                  : AppCubit.get(context).isArabic
                                      ? 'أضف الي السله'
                                      : 'Add To Cart',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(
                            width: 5.0,
                          ),
                          const Icon(
                            Icons.shopping_cart_rounded,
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




///details products
class DetailProductScreen extends StatefulWidget {
  final ProductModel product;
  DetailProductScreen({required this.product});

  @override
  State<DetailProductScreen> createState() => _DetailsProductsScreenState();
}

class _DetailsProductsScreenState extends State<DetailProductScreen> {
  //String sourceCollectionPath = '${CountriesModel.collectionName}/${SharedData.user!.countryId}/${CitiesModel.collectionName}/${SharedData.user!.cityID}/${SpecialOffersModel.collectionName}';
  @override
  Widget build(BuildContext context) {
    String sourceCollectionPath =
        '${CountriesModel.collectionName}/${SharedData.user?.countryId}/${CitiesModel.collectionName}/${SharedData.user?.cityID}/${Categories.collectionName}/${widget.product.categoryId}/${ProductModel.collectionName}';
    String destinationCollectionPath =
        '${MyUser.collectionName}/${SharedData.user?.id}/${WishlistProductModel.collectionName}';
    String destinationCollectionPathAddToBag =
        '${MyUser.collectionName}/${SharedData.user?.id}/${OrderModel.collectionName}';

    //'${MyUser.collectionName}/${SharedData.user!.id}/${AddToBagModel.collectionName}';

    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //if(widget.categories.catId=='fruitsCat')
                ClipRRect(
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
                const SizedBox(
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
                                  AppCubit.get(context).isArabic
                                      ? ' ${widget.product.price} ${widget.product.arabicCoin}'
                                      : ' ${widget.product.price} ${widget.product.englishCoin}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style:  TextStyle(
                                      fontSize: 20,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? 'السعر لكل ${widget.product.unit}'
                                      : 'price per ${widget.product.englishUnit}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            )
                          : Row(
                              children: [
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? ' ${widget.product.priceDes} ${widget.product.arabicCoin}'
                                      : ' ${widget.product.priceDes} ${widget.product.englishCoin}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  width: 10.0,
                                ),
                                Text(
                                  '${widget.product.price}',
                                  style: const TextStyle(
                                    fontSize: 15.0,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? 'السعر لكل ${widget.product.unit}'
                                      : 'price per ${widget.product.englishUnit}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
                const SizedBox(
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
                      color: Colors.black45,
                    ),
                    maxLines: 10,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),

                /// add to bag
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: GestureDetector(
                    onTap:widget.product.quantity==0?null: () {
                      SharedData.user?.id != null
                          ? DialogUtils.showMessage(
                              context, 'هل تريد اضافه المنتج للحقيبه؟',
                              posActionTitle: 'نعم', posAction: () {
                              print("widget.product.quantity ${widget.product.quantity}");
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
                              Constants.showToast(msg: 'تمت الاضافه بنجاح');
                            }, negActionTitle: 'لا', negAction: () {})
                          : DialogUtils.showMessage(
                              context,
                              'يرجي تسجيل الدخول كي تتمكن من الشراء والاضافه الي الحقيبه',
                              posActionTitle: 'تسجيل الدخول',
                              posAction: () {
                                navigateAndFinish(context, LoginScreen());
                              },
                        negAction: (){},
                        negActionTitle: 'ليس الان'
                            );
                    },
                    child: Container(
                      height: 53,
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 30),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          boxShadow: const [
                            BoxShadow(
                                blurRadius: 4,
                                color: Colors.black26,
                                offset: Offset(5, 5))
                          ],
                          borderRadius: BorderRadius.circular(20),
                          gradient:  LinearGradient(
                              colors: widget.product.quantity == 0
                                  ? [Colors.redAccent,Colors.redAccent]
                                  : [AppColors.primary, AppColors.primary])),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                                 widget.product.quantity == 0
                                  ? AppCubit.get(context).isArabic
                                      ? "المنتج غير متاح"
                                      : "product is not Available"
                                  : AppCubit.get(context).isArabic
                                      ? 'أضف الي السله'
                                      : 'Add To Cart',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(
                            width: 5.0,
                          ),
                          const Icon(
                            Icons.shopping_cart_rounded,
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

///details wishlist
class DetailWishListScreen extends StatefulWidget {
  final ProductModel product;
  DetailWishListScreen({required this.product});

  @override
  State<DetailWishListScreen> createState() => _DetailsWishListScreenState();
}

class _DetailsWishListScreenState extends State<DetailWishListScreen> {
  //String sourceCollectionPath = '${CountriesModel.collectionName}/${SharedData.user!.countryId}/${CitiesModel.collectionName}/${SharedData.user!.cityID}/${SpecialOffersModel.collectionName}';
  @override
  Widget build(BuildContext context) {
    String sourceCollectionPath =
        '${MyUser.collectionName}/${SharedData.user!.id}/${WishlistProductModel.collectionName}';
    String destinationCollectionPath =
        '${MyUser.collectionName}/${SharedData.user!.id}/${WishlistProductModel.collectionName}';
    String destinationCollectionPathAddToBag =
        '${MyUser.collectionName}/${SharedData.user!.id}/${OrderModel.collectionName}';

    //'${MyUser.collectionName}/${SharedData.user!.id}/${AddToBagModel.collectionName}';

    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //if(widget.categories.catId=='fruitsCat')
                ClipRRect(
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
                const SizedBox(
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
                                  AppCubit.get(context).isArabic
                                      ? ' ${widget.product.price} ${widget.product.arabicCoin}'
                                      : ' ${widget.product.price} ${widget.product.englishCoin}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: 20,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? 'السعر لكل ${widget.product.unit}'
                                      : 'price per ${widget.product.englishUnit}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            )
                          : Row(
                              children: [
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? ' ${widget.product.priceDes} ${widget.product.arabicCoin}'
                                      : ' ${widget.product.priceDes} ${widget.product.englishCoin}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  width: 10.0,
                                ),
                                Text(
                                  '${widget.product.price}',
                                  style: const TextStyle(
                                    fontSize: 15.0,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? 'السعر لكل ${widget.product.unit}'
                                      : 'price per ${widget.product.englishUnit}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
                const SizedBox(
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
                      color: Colors.black45,
                    ),
                    maxLines: 10,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),

                /// add to bag
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: GestureDetector(
                    onTap: () {
                      SharedData.user?.id != null
                          ? DialogUtils.showMessage(
                              context, 'هل تريد اضافه المنتج للحقيبه؟',
                              posActionTitle: 'نعم', posAction: () {
                              MyDataBase.copyDocumentWithSameId(
                                  sourceCollectionPath,
                                  widget.product.id!,
                                  destinationCollectionPathAddToBag);
                              Constants.showToast(msg: 'تمت الاضافه بنجاح');
                            }, negActionTitle: 'لا', negAction: () {})
                          : DialogUtils.showMessage(
                              context,
                              'يرجي تسجيل الدخول كي تتمكن من الشراء والاضافه الي الحقيبه',
                              posActionTitle: 'تسجيل الدخول',
                              posAction: () {
                                navigateAndFinish(context, LoginScreen());
                              },
                            );
                    },
                    child: Container(
                      height: 53,
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 30),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          boxShadow: const [
                            BoxShadow(
                                blurRadius: 4,
                                color: Colors.black26,
                                offset: Offset(5, 5))
                          ],
                          borderRadius: BorderRadius.circular(20),
                          gradient:  LinearGradient(
                              colors: [AppColors.primary, AppColors.primary])),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                              AppCubit.get(context).isArabic
                                  ? 'اضف الي السله'
                                  : 'Add To Cart',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(
                            width: 5.0,
                          ),
                          const Icon(
                            Icons.shopping_cart_rounded,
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
