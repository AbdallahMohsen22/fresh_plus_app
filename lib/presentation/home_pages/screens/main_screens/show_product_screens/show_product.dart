import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/presentation/cubit/app_cubit/home_cubit.dart';
import '../../../../../../../core/utils/alert/firebase_constants.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/constants.dart';
import '../../../../../database/my_database.dart';
import '../../../../models/models/categories_models/categories_model.dart';
import '../../../../models/models/products_models/product_model.dart';
import '../../../../widget/sliver_gridview.dart';
import '../../../../widget/widgets/material_widgets/sabt.dart';
import '../../../widgets/product_widget/sub_cat_product/sub_cat_widget.dart';
import '../../../widgets/product_items/product_item.dart';
import 'get_search_result.dart';

class ShowProduct extends StatefulWidget {
  final Categories categories;
  ShowProduct(this.categories);

  @override
  State<ShowProduct> createState() => _ShowProductState();
}

class _ShowProductState extends State<ShowProduct> {
  var searchController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          AppCubit.get(context).isArabic
              ? '${widget.categories.arabicName}'
              : '${widget.categories.englishName}',
          style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
              onPressed: () {
                showSearch(
                    context: context,
                    delegate: SearchProduct(category: widget.categories));
              },
              icon: const Icon(IconlyLight.search))
        ],
      ),
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          ///التصنيفات
          SliverAppBar(
            primary: true,
            pinned: false,
            expandedHeight: 60,
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            title: SABT(
                child: Row(
              children: [
                Text(
                  AppCubit.get(context).isArabic ? 'التصنيفات' : 'Categories',
                  style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 25.0,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  width: 3.0,
                ),
                Icon(IconlyBroken.arrow_down_2, color: AppColors.primary),
                const Spacer(),
                SpinKitThreeBounce(
                  size: 15,
                  itemBuilder: (BuildContext context, int index) {
                    return const DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black,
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
              background: //Image.network('https://food.unl.edu/newsletters/images/food-groups.png', )

                  Container(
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
                              ? 'التصنيفات'
                              : 'Categories',
                          style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 25.0,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          width: 3.0,
                        ),
                        Icon(IconlyBroken.arrow_up_2, color: AppColors.primary),
                        const Spacer(),
                        SpinKitDancingSquare(
                          size: 30,
                          itemBuilder: (BuildContext context, int index) {
                            return DecoratedBox(
                              decoration:
                                  BoxDecoration(color: AppColors.primary),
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
            child: SizedBox(
              height: 70,
              child: StreamBuilder(
                ///add id s
                stream: SharedData.user?.id != null
                    ? MyDataBase.getSubCategoriesList(
                        SharedData.user!.countryId!,
                        SharedData.user!.cityID!,
                        widget.categories.id!)
                    : MyDataBase.getSubCategoriesList(
                        FirebaseConstants.saudiArabiaID,
                        FirebaseConstants.gadaId,
                        widget.categories.id!),
                builder: (context, snapshot) {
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
                          height: 70,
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
                              child: Container(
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
                    return Center(
                      child: Text(snapshot.error.toString()),
                    );
                  } else if (snapshot.hasData) {
                    var subCatItems =
                        snapshot.data?.docs.map((doc) => doc.data()).toList();

                    return subCatItems!.isEmpty
                        ? Center(
                            child: Center(
                            child: Text(
                              AppCubit.get(context).isArabic
                                  ? "لا يوجد أقسام هنا حاليا"
                                  : "There are no sections here currently",
                              style: TextStyle(
                                  fontSize: 15.0, fontWeight: FontWeight.bold),
                            ),
                          ))
                        : ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (_, index) {
                              //return CategorySmallItem();
                              return SubCatProductForUser(
                                index: index,
                                category: widget.categories,
                                countryId: SharedData.user?.countryId ??
                                    FirebaseConstants.saudiArabiaID,
                                cityId: SharedData.user?.cityID ??
                                    FirebaseConstants.gadaId,
                                subCat: subCatItems[index],
                              );
                            },
                            //separatorBuilder: (_,index) =>SizedBox(width: 5.0,),
                            itemCount: subCatItems.length);
                  } else {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                },
              ),
            ),
          ),

          // ///most order
          // SliverAppBar(
          //   primary: true,
          //   pinned: true,
          //   expandedHeight: 75,
          //   backgroundColor: Colors.white,
          //   automaticallyImplyLeading: false,
          //   title: SABT(
          //       child: Row(
          //     children: [
          //       Text(
          //         AppCubit.get(context).isArabic
          //             ? 'الأكثر طلبا'
          //             : 'Most Orders',
          //         style: TextStyle(
          //             color: AppColors.primary,
          //             fontSize: 25.0,
          //             fontWeight: FontWeight.bold),
          //       ),
          //       const SizedBox(
          //         width: 3.0,
          //       ),
          //       Icon(
          //         IconlyBroken.arrow_down_2,
          //         color: AppColors.primary,
          //       ),
          //       const Spacer(),
          //       SpinKitThreeBounce(
          //         size: 15,
          //         itemBuilder: (BuildContext context, int index) {
          //           return DecoratedBox(
          //             decoration: BoxDecoration(
          //               color: AppColors.primary,
          //             ),
          //           );
          //         },
          //       ),
          //       const SizedBox(
          //         width: 10.0,
          //       )
          //     ],
          //   )),
          //   centerTitle: false,
          //   flexibleSpace: FlexibleSpaceBar(
          //     background: Container(
          //       color: Colors.transparent,
          //       child: Column(
          //         crossAxisAlignment: CrossAxisAlignment.end,
          //         mainAxisAlignment: MainAxisAlignment.end,
          //         children: [
          //           Row(
          //             children: [
          //               const SizedBox(
          //                 width: 15.0,
          //               ),
          //               Text(
          //                 AppCubit.get(context).isArabic
          //                     ? 'الأكثر طلبا'
          //                     : 'Most Orders',
          //                 style: TextStyle(
          //                     color: AppColors.primary,
          //                     fontSize: 25.0,
          //                     fontWeight: FontWeight.bold),
          //               ),
          //               const SizedBox(
          //                 width: 3,
          //               ),
          //               Icon(
          //                 IconlyBroken.arrow_up_2,
          //                 color: AppColors.primary,
          //               ),
          //               const Spacer(),
          //               SpinKitDancingSquare(
          //                 size: 30,
          //                 itemBuilder: (BuildContext context, int index) {
          //                   return DecoratedBox(
          //                     decoration: BoxDecoration(
          //                       color: AppColors.primary,
          //                     ),
          //                   );
          //                 },
          //               ),
          //               const SizedBox(
          //                 width: 10.0,
          //               )
          //             ],
          //           ),
          //         ],
          //       ),
          //     ),
          //   ),
          // ),
          // const SliverToBoxAdapter(
          //   child: SizedBox(
          //     height: 3.0,
          //   ),
          // ),
          // SliverToBoxAdapter(
          //   child: SizedBox(
          //     child: StreamBuilder<QuerySnapshot<ProductModel>>(
          //       stream: SharedData.user?.id != null
          //           ? MyDataBase.getStreamMostOrderInCatCollection(
          //               SharedData.user!.countryId!,
          //               SharedData.user!.cityID!,
          //               widget.categories.id!)
          //           : MyDataBase.getStreamMostOrderInCatCollection(
          //               FirebaseConstants.saudiArabiaID,
          //               FirebaseConstants.gadaId,
          //               widget.categories.id!),
          //       builder: (buildContext, snapshot) {
          //         if (snapshot.connectionState == ConnectionState.waiting) {
          //           return Padding(
          //                 padding: const EdgeInsets.all(8.0),
          //                 child: GridView.builder(
          //                   shrinkWrap: true,
          //                   physics: const NeverScrollableScrollPhysics(),
          //                   gridDelegate:
          //                   const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
          //                     mainAxisSpacing: 5.0,
          //                     crossAxisSpacing: 10,
          //                     height: 120,
          //                     //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
          //                     crossAxisCount: 4,
          //                   ),
          //                   itemBuilder: (_, index) {
          //                     return ClipRRect(
          //                       borderRadius: const BorderRadius.only(
          //                         topLeft: Radius.circular(15),
          //                         topRight: Radius.circular(15),
          //                         bottomRight: Radius.circular(15),
          //                         bottomLeft: Radius.circular(15),
          //                       ),
          //                       child:Container(
          //                         color: Colors.grey[200],
          //                       ),
          //                     );

          //                   },
          //                   itemCount: 4,
          //                 ),
          //               );}
          //         if (snapshot.hasError) {
          //           return const Center(
          //             child: Column(
          //               children: [
          //                 Text('Loading Error... ,'
          //                     'Try Again Later '),
          //               ],
          //             ),
          //           );
          //         }

          //         var posts =
          //             snapshot.data?.docs.map((doc) => doc.data()).toList();

          //         return posts!.isEmpty
          //             ? Center(
          //                 child: Text(
          //                   AppCubit.get(context).isArabic
          //                       ? "ستظهر هنا المنتجات الأكثر استخدامًا"
          //                       : "The most ordered products will appear here",
          //                   style: TextStyle(
          //                       fontSize: 15.0, fontWeight: FontWeight.bold),
          //                 ),
          //               )
          //             : CarouselSlider.builder(
          //                 itemCount: posts.length,
          //                 itemBuilder: (context, index, realIndex) {
          //                   return PoPularProductWidget(posts[index],
          //                       index: index);
          //                 },
          //                 options: CarouselOptions(
          //                   height: 155,
          //                   autoPlay: true,
          //                   autoPlayInterval: const Duration(seconds: 3),
          //                   autoPlayAnimationDuration:
          //                       const Duration(milliseconds: 500),
          //                   autoPlayCurve: Curves.easeInCubic,
          //                   viewportFraction:
          //                       (MediaQuery.of(context).size.width > 1200)
          //                           ? 0.1
          //                           : (MediaQuery.of(context).size.width > 850)
          //                               ? 0.2
          //                               : 0.3,
          //                 ),
          //               );
          //         //     Padding(
          //         //   padding: const EdgeInsets.all(8.0),
          //         //   child: GridView.builder(
          //         //     shrinkWrap: true,
          //         //     physics: const NeverScrollableScrollPhysics(),
          //         //     gridDelegate:
          //         //     SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
          //         //       mainAxisSpacing: 5.0,
          //         //       crossAxisSpacing: 5,
          //         //       height: 280,
          //         //       //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
          //         //       crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 6 :(MediaQuery.of(context).size.width > 850) ? 4: 2,
          //         //     ),
          //         //     itemBuilder: (_, index) {
          //         //       return  ProductItem(
          //         //         posts[index],
          //         //         widget.categories,
          //         //         index: index,
          //         //       );
          //         //     },
          //         //     itemCount: posts.length,
          //         //   ),
          //         // );
          //       },
          //     ),
          //   ),
          // ),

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
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  width: 3.0,
                ),
                Icon(
                  IconlyBroken.arrow_down_2,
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
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Icon(
                          IconlyBroken.arrow_up_2,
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
            child: StreamBuilder<QuerySnapshot<ProductModel>>(
              stream: SharedData.user?.id != null
                  ? MyDataBase.getProductCollection(SharedData.user!.countryId!,
                          SharedData.user!.cityID!, widget.categories.id!)
                      .snapshots()
                  : MyDataBase.getProductCollection(
                          FirebaseConstants.saudiArabiaID,
                          FirebaseConstants.gadaId,
                          widget.categories.id!)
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
                            child: Container(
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
                          AppCubit.get(context).isArabic
                              ? "لم يتم إضافة أي منتجات هنا"
                              : "No products added here",
                          style: TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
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
                            crossAxisCount:
                                (MediaQuery.of(context).size.width > 1200)
                                    ? 6
                                    : (MediaQuery.of(context).size.width > 850)
                                        ? 4
                                        : 2,
                          ),
                          itemBuilder: (_, index) {
                            return ProductItem(
                              posts[index],
                              widget.categories,
                              index: index,
                            );
                          },
                          itemCount: posts.length,
                        ),
                      );
              },
            ),
          )
        ],
      ),
    );
  }
}
