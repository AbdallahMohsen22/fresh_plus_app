import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:iconly/iconly.dart';
import '../../../../../core/utils/alert/firebase_constants.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/constants.dart';
import '../../../../models/models/categories_models/categories_model.dart';
import '../../../../models/models/categories_models/sub_cat_model.dart';
import '../../../../../database/my_database.dart';
import '../../../../cubit/app_cubit/home_cubit.dart';
import '../../../../models/models/products_models/product_model.dart';
import '../../../../widget/sliver_gridview.dart';
import '../../../../widget/widgets/material_widgets/sabt.dart';
import '../../../widgets/product_widget/sub_cat_product/product_sub_cat_item.dart';
import '../../../widgets/product_widget/sub_cat_product/search_sub_cat.dart';


class ShowUserSubCatProduct extends StatefulWidget {
  final String countryId;
  final String cityId;
  final Categories categories;
  final SubCategories subCat;

  ShowUserSubCatProduct(
      {required this.subCat,
      required this.categories,
      required this.countryId,
      required this.cityId});

  @override
  State<ShowUserSubCatProduct> createState() => _ShowUserSubCatProductState();
}

class _ShowUserSubCatProductState extends State<ShowUserSubCatProduct> {
  var searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){
            showSearch(context: context, delegate: SearchSubProduct(category: widget.categories, subCat: widget.subCat));

          }, icon: Icon(
              IconlyLight.search
          ))
        ],
        title: Text(AppCubit.get(context).isArabic
            ? widget.subCat.arabicName!
            : widget.subCat.englishName!,
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20.0
          ),
        ),
        centerTitle: false,
      ),
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          ///most order
          SliverAppBar(
            primary: true,
            pinned: true,
            expandedHeight: 75,
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            title: SABT(
                child: Row(
                  children: [
                    Text(
                      AppCubit.get(context).isArabic
                          ? 'الأكثر طلبا'
                          : 'Most Orders',
                      style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 25.0,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    const SizedBox(
                      width: 3.0,
                    ),
                    Icon(IconlyBroken.arrow_down_2,
                      color: AppColors.primary,
                    ),
                    const Spacer(),

                    SpinKitThreeBounce(
                      size: 15,
                      itemBuilder: (BuildContext context, int index) {
                        return DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      width: 10.0,
                    )


                  ],
                )),
            centerTitle: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: Colors.transparent,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        const SizedBox(
                          width: 15.0,
                        ),
                        Text(
                          AppCubit.get(context).isArabic
                              ? 'الأكثر طلبا'
                              : 'Most Orders',
                          style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 25.0,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                        const SizedBox(width: 3,),
                        Icon(IconlyBroken.arrow_up_2,
                          color: AppColors.primary,
                        ),
                        const Spacer(),
                        SpinKitDancingSquare(
                          size: 30,
                          itemBuilder: (BuildContext context, int index) {
                            return DecoratedBox(
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                              ),
                            );
                          },
                        ),
                        const SizedBox(
                          width: 10.0,
                        )


                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 3.0,
            ),
          ),
          /// here put most order in cat
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 3.0,
            ),
          ),
          SliverToBoxAdapter(
            child: StreamBuilder<QuerySnapshot<ProductModel>>(
              stream: SharedData.user?.id != null ?  MyDataBase.getStreamMostOrderInSubCatCollection(
                  SharedData.user!.countryId!,
                  SharedData.user!.cityID!,
                  widget.categories.id!,
                widget.subCat.id!,
              ):MyDataBase.getStreamMostOrderInSubCatCollection(
                  FirebaseConstants.saudiArabiaID,
                  FirebaseConstants.gadaId,
                  widget.categories.id!,
                widget.subCat.id!,
              ),
              builder: (buildContext, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                        mainAxisSpacing: 0,
                        crossAxisSpacing: 0,
                        height: 250,
                        //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                        crossAxisCount: 2,
                      ),
                      itemBuilder: (_, index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                              bottomLeft: Radius.circular(15),
                            ),
                            child:Container(
                              color: Colors.grey[200],
                            ),
                          ),
                        );

                      },
                      itemCount: 2,
                    ),
                  );
                }
                if (snapshot.hasError) {
                  return const Center(
                    child: Column(
                      children: [
                        Text('Loading Error... ,'
                            'Try Again Later '),
                      ],
                    ),
                  );
                }

                var posts =
                snapshot.data?.docs.map((doc) => doc.data()).toList();

                return posts!.isEmpty
                    ? Center(
                  child: Text(
                    AppCubit.get(context).isArabic?"ستظهر هنا المنتجات الأكثر استخدامًا":"The most ordered products will appear here",
                    style: TextStyle(
                      fontSize: 15.0,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                )
                    : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                      mainAxisSpacing: 5.0,
                      crossAxisSpacing: 5,
                      height: 280,
                      //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                      crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 6 :(MediaQuery.of(context).size.width > 850) ? 4: 2,
                    ),
                    itemBuilder: (_, index) {
                      return  SubProductItem(


                        index: index, product:posts[index], categories: widget.categories, subCat: widget.subCat,
                      );
                    },
                    itemCount: posts.length ,
                  ),
                );
              },
            ),
          ),

          ///All products
          SliverAppBar(
            primary: true,
            pinned: true,
            expandedHeight: 75,
            backgroundColor: Colors.white,
            title: SABT(
                child: Row(
                  children: [
                    Text(
                      AppCubit.get(context).isArabic
                          ? 'جميع المنتجات'
                          : 'All products',
                      style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 25.0,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    const SizedBox(
                      width: 3.0,
                    ),
                    Icon(IconlyBroken.arrow_down_2,
                      color: AppColors.primary,
                    ),
                    const Spacer(),

                    SpinKitThreeBounce(
                      size: 15,
                      itemBuilder: (BuildContext context, int index) {
                        return DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      width: 10.0,
                    )


                  ],
                )),
            automaticallyImplyLeading: false,
            centerTitle: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: Colors.transparent,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        const SizedBox(
                          width: 15.0,
                        ),
                        Text(
                          AppCubit.get(context).isArabic
                              ? 'جميع المنتجات'
                              : 'All products',
                          style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 25.0,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                        const SizedBox(width: 3,),
                        Icon(IconlyBroken.arrow_up_2,
                          color: AppColors.primary,
                        ),
                        const Spacer(),
                        SpinKitDancingSquare(
                          size: 30,
                          itemBuilder: (BuildContext context, int index) {
                            return DecoratedBox(
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                              ),
                            );
                          },
                        ),
                        const SizedBox(
                          width: 10.0,
                        )


                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 3.0,
            ),
          ),


          SliverToBoxAdapter(
            child:StreamBuilder<QuerySnapshot<ProductModel>>(
              stream: MyDataBase.getProductSubCatCollection(widget.countryId,
                  widget.cityId, widget.categories.id!, widget.subCat.id!)
                  .snapshots(),
              builder: (buildContext, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                        mainAxisSpacing: 0,
                        crossAxisSpacing: 0,
                        height: 250,
                        //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                        crossAxisCount: 2,
                      ),
                      itemBuilder: (_, index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                              bottomLeft: Radius.circular(15),
                            ),
                            child:Container(
                              color: Colors.grey[200],
                            ),
                          ),
                        );

                      },
                      itemCount: 4,
                    ),
                  );
                }
                if (snapshot.hasError) {
                  return const Center(
                    child: Column(
                      children: [
                        Text('Loading Error... ,'
                            'Try Again Later '),
                      ],
                    ),
                  );
                }

                var posts =
                snapshot.data?.docs.map((doc) => doc.data()).toList();

                return posts!.isEmpty
                    ? Center(
                  child: Text(
                    AppCubit.get(context).isArabic?"ستظهر هنا المنتجات الأكثر استخدامًا":"The most ordered products will appear here",
                    style: TextStyle(
                        fontSize: 15.0,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                )
                    : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                      mainAxisSpacing: 5.0,
                      crossAxisSpacing: 5,
                      height: 280,
                      //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                      crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 6 :(MediaQuery.of(context).size.width > 850) ? 4: 2,
                    ),
                    itemBuilder: (_, index) {
                      return  SubProductItem(
                        categories: widget.categories,
                        product: posts[index],
                        subCat: widget.subCat,
                        index: index,
                      );
                    },
                    itemCount: posts.length ,
                  ),
                );
              },
            ),
          )
        ],
        /*
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      AppCubit.get(context).isArabic?"المنتجات":'Products',
                      style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    Spacer(),
                    SpinKitDancingSquare(
                      size: 30,
                      itemBuilder: (BuildContext context, int index) {
                        return DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                          ),
                        );
                      },
                    ),

                  ],
                ),
                SizedBox(
                  height: 5.0,
                ),
                Expanded(
                    child: StreamBuilder<QuerySnapshot<ProductModel>>(
                  stream: MyDataBase.getProductSubCatCollection(widget.countryId,
                          widget.cityId, widget.categories.id!, widget.subCat.id!)
                      .snapshots(),
                  builder: (buildContext, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (snapshot.hasError) {
                      return const Center(
                        child: Column(
                          children: [
                            Text('Loading Error... ,'
                                'Try Again Later '),
                          ],
                        ),
                      );
                    }

                    var posts =
                        snapshot.data?.docs.map((doc) => doc.data()).toList();

                    return GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                        mainAxisSpacing: 5.0,
                        crossAxisSpacing: 5,
                        height: 280,
                        //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                            crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 6 :(MediaQuery.of(context).size.width > 850) ? 4: 2,
                      ),
                      itemBuilder: (_, index) {
                        return SubProductItem(
                          categories: widget.categories,
                          product: posts![index],
                          subCat: widget.subCat,
                          index: index,
                        );
                      },
                      itemCount: posts?.length ?? 0,
                    );
                  },
                )
                 ),
                const SizedBox(
                  height: 15.0,
                ),
              ],
            ),
          ),
        ),

         */
      ),
    );
  }
}
