import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/core/spacing.dart';
import '../../../../../../../core/utils/constants.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../database/my_database.dart';
import '../../../../cubit/app_cubit/home_cubit.dart';
import '../../../../cubit/app_cubit/home_states.dart';
import '../../../../models/models/products_models/product_model.dart';
import '../../../../widget/sliver_gridview.dart';

import '../../../../../../../core/utils/hex_color.dart';
import '../../../../widget/widgets/material_widgets/sabt.dart';
import '../../../widgets/category_widget/cat_widget.dart';
import '../../../widgets/product_items/popular_widget.dart';
import '../../../widgets/product_items/special_product_item.dart';

class NewHome extends StatefulWidget {
  const NewHome({super.key});

  @override
  State<NewHome> createState() => _NewHomeState();
}

class _NewHomeState extends State<NewHome> {
  List colors = [
    HexColor('#AED6F1'),
    HexColor('#A3E4D7'),
    HexColor('#c4a7e7'),
    HexColor('#FADBD8'),
    HexColor('#F9E79F'),
    HexColor('#D6DBDF'),
    HexColor('#FFBF00'),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          body: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [


                ///adds

                // SliverToBoxAdapter(
                //   child: StreamBuilder(
                //     ///add id s
                //     stream: MyDataBase.getAdds(
                //         SharedData.user!.countryId!, SharedData.user!.cityID!),
                //     builder: (context, snapshot) {

                //       if (snapshot.connectionState == ConnectionState.waiting) {
                //         return Padding(
                //           padding: const EdgeInsets.all(8.0),
                //           child: GridView.builder(
                //             shrinkWrap: true,
                //             physics: const NeverScrollableScrollPhysics(),
                //             gridDelegate:
                //             const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                //               mainAxisSpacing: 5.0,
                //               crossAxisSpacing: 10,
                //               height: 120,
                //               //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                //               crossAxisCount: 1,
                //             ),
                //             itemBuilder: (_, index) {
                //               return ClipRRect(
                //                 borderRadius: const BorderRadius.only(
                //                   topLeft: Radius.circular(15),
                //                   topRight: Radius.circular(15),
                //                   bottomRight: Radius.circular(15),
                //                   bottomLeft: Radius.circular(15),
                //                 ),
                //                 child:Container(
                //                   color: Colors.grey[200],
                //                 ),
                //               );

                //             },
                //             itemCount: 1,
                //           ),
                //         );
                //       }
                //       if (snapshot.hasError) {
                //         return Center(
                //           child: Text(snapshot.error.toString()),
                //         );
                //       }
                //       else if (snapshot.hasData) {
                //         var adds = snapshot.data?.docs
                //             .map((doc) => doc.data())
                //             .toList();

                //         return SharedData.user?.id == null
                //             ? const SizedBox(
                //           height: 10,
                //         )
                //             : adds!.isEmpty
                //             ? SizedBox(
                //           height: 0.5,
                //           width: 0.5,
                //         )

                //             : CarouselSlider.builder(
                //           itemCount: adds.length,
                //           itemBuilder: (context, index, realIndex) {
                //             return Padding(
                //               padding: const EdgeInsets.all(8.0),
                //               child: Container(
                //                 width: double.infinity,
                //                 height: 170,
                //                 decoration: BoxDecoration(
                //                   borderRadius: const BorderRadius.all(Radius.circular(12)),
                //                   image: DecorationImage(
                //                       image: NetworkImage(adds[index].imageUrl!), fit: BoxFit.fill),
                //                 ),
                //               ),
                //             );
                //           },
                //           options: CarouselOptions(
                //             height: 170,
                //             enlargeCenterPage: false,
                //             autoPlay: true,
                //             aspectRatio: 15 / 14,
                //             autoPlayCurve: Curves.linear,
                //             enableInfiniteScroll: true,
                //             autoPlayAnimationDuration:
                //             const Duration(milliseconds: 500),
                //             viewportFraction: 1.00,
                //           ),
                //         );
                //       } else {
                //         return Center(
                //           child: SpinKitDancingSquare(
                //             size: 30,
                //             itemBuilder: (BuildContext context, int index) {
                //               return const DecoratedBox(
                //                 decoration: BoxDecoration(
                //                   color: Colors.black,
                //                 ),
                //               );
                //             },
                //           ),
                //         );
                //       }
                //     },
                //   ),
                // ),


                ///most order
                SliverAppBar(
                  primary: true,
                  pinned: false,
                  expandedHeight: 60,
                  backgroundColor: Colors.white,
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
                          color: AppColors.primary
                      ),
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
                                    ? 'الأكثر طلبا'
                                    : 'Most Orders',
                                style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25.0
                                ),
                              ),
                              SizedBox(width: 3.0,),
                              Icon(IconlyBroken.arrow_up_2,
                                  color: AppColors.primary
                              ),
                              const Spacer(),
                              SpinKitDancingSquare(
                                size: 30,
                                itemBuilder: (BuildContext context, int index) {
                                  return DecoratedBox(
                                    decoration: BoxDecoration(
                                        color: AppColors.primary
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
                    height: 5.0,
                  ),
                ),

                ///carouserSlider with stream
                SliverToBoxAdapter(
                  child: StreamBuilder(
                    ///add id s
                    stream: MyDataBase.getPopularRealCollection(
                        SharedData.user!.countryId!, SharedData.user!.cityID!),
                    builder: (context, snapshot) {

                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                              mainAxisSpacing: 5.0,
                              crossAxisSpacing: 10,
                              height: 120,
                              //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                              crossAxisCount: 4,
                            ),
                            itemBuilder: (_, index) {
                              return ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(15),
                                  topRight: Radius.circular(15),
                                  bottomRight: Radius.circular(15),
                                  bottomLeft: Radius.circular(15),
                                ),
                                child:Container(
                                  color: Colors.grey[200],
                                ),
                              );

                            },
                            itemCount: 4,
                          ),
                        );
                      }

                      if (snapshot.hasError) {
                        return Center(
                          child: Text(snapshot.error.toString()),
                        );
                      } else if (snapshot.hasData) {
                        var categories = snapshot.data?.docs
                            .map((doc) => doc.data())
                            .toList();

                        return SharedData.user?.id == null
                            ? const SizedBox(
                                height: 10,
                              )
                            : categories!.isEmpty
                                ?Center(
                          child: Text(
                            AppCubit.get(context).isArabic?"ستظهر هنا المنتجات الأكثر استخدامًا":"The most ordered products will appear here",
                            style: TextStyle(
                                fontSize: 15.0,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                        )

                          : CarouselSlider.builder(
                                    itemCount: categories.length,
                                    itemBuilder: (context, index, realIndex) {
                                      return PoPularProductWidget(
                                          categories[index],
                                          index: index);
                                    },
                                    options: CarouselOptions(
                                      height: height(context)*0.2,
                                      autoPlay: true,
                                      autoPlayInterval: const Duration(seconds: 3),
                                      autoPlayAnimationDuration: const Duration(milliseconds: 500),
                                      autoPlayCurve: Curves.easeInCubic,
                                      viewportFraction: (MediaQuery.of(context).size.width > 1200) ? 0.1 :(MediaQuery.of(context).size.width > 850) ? 0.2: 0.3,
                                    ),
                                  );
                      } else {
                        return Center(
                          child: SpinKitDancingSquare(
                            size: 30,
                            itemBuilder: (BuildContext context, int index) {
                              return const DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                ),
                              );
                            },
                          ),
                        );
                      }
                    },
                  ),
                ),





                ///Categories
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
                            ? 'الاقسام'
                            : 'Categories',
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
                                    ? 'الاقسام'
                                    : 'Categories',
                                style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 25.0,
                                    fontWeight: FontWeight.bold
                                ),
                              ),
                              const SizedBox(
                                width: 3.0,
                              ),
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
                    height: 5.0,
                  ),
                ),
                SliverToBoxAdapter(
                  child: StreamBuilder(
                    ///add id s
                    stream: MyDataBase.getCategoriesList(
                        SharedData.user!.countryId!, SharedData.user!.cityID!),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                              mainAxisSpacing: 5.0,
                              crossAxisSpacing: 10,
                              height: 70,
                              //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                              crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 8 :(MediaQuery.of(context).size.width > 850) ? 6: 4,
                            ),
                            itemBuilder: (_, index) {
                              return ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(15),
                                  topRight: Radius.circular(15),
                                  bottomRight: Radius.circular(15),
                                  bottomLeft: Radius.circular(15),
                                ),
                                child:Container(
                                  color: Colors.grey[200],
                                ),
                              );

                            },
                            itemCount: 8,
                          ),
                        );
                      }


                      if (snapshot.hasError) {
                        return Center(
                          child: Text(snapshot.error.toString()),
                        );
                      } else if (snapshot.hasData) {
                        var categories = snapshot.data?.docs
                            .map((doc) => doc.data())
                            .toList();

                        return categories!.isEmpty
                            ? Center(
                            child: Center(
                              child: Text(
                                AppCubit.get(context).isArabic?"لا يوجد أقسام هنا حاليا":"There are no sections here currently",
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.bold
                                ),
                              ),
                            )
                        )
                            : GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                                  mainAxisSpacing: 5.0,
                                  crossAxisSpacing: 5,
                                  height: 70,
                                  //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                                  crossAxisCount:(MediaQuery.of(context).size.width > 1200) ? 8 :(MediaQuery.of(context).size.width > 850) ? 6: 4,
                                ),
                                itemBuilder: (_, index) {
                                  return CategoryWidget(
                                    categories[index],
                                    index: index,
                                  );
                                },
                                itemCount: categories.length ,
                              );
                      } else {
                        return Center(
                          child: SpinKitDancingSquare(
                            size: 30,
                            itemBuilder: (BuildContext context, int index) {
                              return DecoratedBox(
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                ),
                              );
                            },
                          ),
                        );
                      }
                    },
                  ),
                ),

                ///Special Offers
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
                            ? 'العروض المميزة'
                            : 'Special Offers',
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
                                    ? 'العروض المميزه'
                                    : 'Special Offers',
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
                    height: 10.0,
                  ),
                ),
                SliverToBoxAdapter(
                  child: StreamBuilder<QuerySnapshot<ProductModel>>(
                    stream: MyDataBase.getSpecialOffersCollection(
                            SharedData.user!.countryId!,
                            SharedData.user!.cityID!)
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
                          child: Center(
                            child: Text(
                              AppCubit.get(context).isArabic?"لا يوجد عروض مميزة حاليا":"There are no special offers currently",
                              style: TextStyle(
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          )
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
                                  return SpecialProductItem(
                                    posts[index],
                                    index: index,
                                  );
                                },
                                itemCount: posts.length,
                              ),
                            );
                    },
                  ),
                )
              ]),
        );
      },
      //child: ,
    );
  }
}
