import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:iconly/iconly.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/utils/hex_color.dart';
import '../../../../core/utils/icon_brocken.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../config/base/dialog_utils.dart';
import '../../../core/spacing.dart';
import '../../../core/utils/alert/firebase_constants.dart';
import '../../../core/utils/app_colors.dart';
import '../../../database/my_database.dart';
import '../../auth_screen/login_by_cubit/new_login_screen.dart';
import '../../cubit/app_cubit/home_cubit.dart';
import '../../cubit/app_cubit/home_states.dart';
import '../../home_pages/screens/settings_screens/about_us.dart';
import '../../home_pages/widgets/category_widget/cat_widget.dart';
import '../../home_pages/widgets/product_items/popular_widget.dart';
import '../../home_pages/widgets/product_items/special_product_item.dart';
import '../../models/models/products_models/product_model.dart';
import '../../widget/sliver_gridview.dart';
import '../../widget/widgets/material_widgets/default_line_widget.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import '../../widget/widgets/material_widgets/sabt.dart';
import '../../widget/widgets/platte.dart';

class FirstShowScreen extends StatefulWidget {
  const FirstShowScreen({super.key});

  @override
  State<FirstShowScreen> createState() => _FirstShowScreenState();
}

class _FirstShowScreenState extends State<FirstShowScreen> {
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
        listener: (context, states) {},
        builder: (context, states) {

          return DefaultTabController(
            length: 4,
            child: Scaffold(
              appBar: AppBar(
                centerTitle: false,
                title: Row(
                  children: [
                    SizedBox(
                      width: 50,
                      height: 50,
                      child: Center(
                        child: Image.asset(
                          'assets/images/orange_logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Text(
                      AppCubit.get(context).isArabic ? "فريش +" : 'Fresh +',
                      style:
                          const TextStyle(color: Colors.white, fontSize: 25.0),
                    ),
                  ],
                ),
                bottom: TabBar(
                  labelStyle: const TextStyle(
                      fontSize: 14.0, fontWeight: FontWeight.bold),
                  labelColor: Colors.black,
                  isScrollable: false,
                  indicatorSize: TabBarIndicatorSize.label,
                  indicatorColor: Colors.green,
                  unselectedLabelColor: Colors.white,
                  tabs: [
                    Tab(
                        text: AppCubit.get(context).isArabic
                            ? 'الرئيسيه'
                            : 'Home',
                        icon: const Icon(
                          IconlyBold.home,
                        )),
                    Tab(
                        text: AppCubit.get(context).isArabic
                            ? 'المفضله'
                            : 'WishList',
                        icon: const Icon(
                          IconlyBold.heart,
                        )),
                    Tab(
                        text: AppCubit.get(context).isArabic
                            ? 'الفواتير'
                            : 'Bills',
                        icon: const Icon(
                          IconlyBold.paper,
                        )),
                    Tab(
                        text: AppCubit.get(context).isArabic
                            ? 'الاعدادات'
                            : 'Setting',
                        icon: const Icon(
                          IconlyBold.setting,
                        )),
                  ],
                ),
              ),

              ///floating action

              floatingActionButton: FloatingActionButton.extended(
                heroTag: "btn1",
                backgroundColor: AppColors.primary,
                shape: StadiumBorder(
                  side: BorderSide(color: AppColors.primary, width: 4),
                ),
                onPressed: () {
                  /// action in floating
                  DialogUtils.showMessage(
                      context, "يرجي تسجيل الدخول كي تتمكن من الشراء ",
                      posActionTitle: 'تسجيل الدخول', posAction: () {
                    navigateAndFinish(context, LoginScreen());
                  }, negActionTitle: 'ليس الان', negAction: () {});
                  //ShowBagScreen()
                },
                label: Text(
                  AppCubit.get(context).isArabic
                      ? "انهاء الطلب"
                      : 'Finish Order',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15.0,
                      fontWeight: FontWeight.bold),
                ),
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              body: TabBarView(
                children: [
                  ///first Tab >>> home screen

                  firstPageHomeScreen(),

                  ///second tab >>> WishList Screen
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            const Center(
                                child: Icon(
                              IconlyBold.heart,
                              color: Colors.black,
                              size: 150.0,
                            )),
                            const SizedBox(
                              height: 20.0,
                            ),
                            Text(
                              AppCubit.get(context).isArabic
                                  ? "اضف بعض المنتجات الى قائمه رغباتك"
                                  : 'Add Some Product To your WishList ',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// third tab >>> my orders
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            const Icon(
                              IconlyBold.paper,
                              size: 150,
                              color: Colors.black,
                            ),
                            const SizedBox(
                              height: 20.0,
                            ),
                            Text(
                              AppCubit.get(context).isArabic
                                  ? 'لم يتم طلب اي طلبات'
                                  : 'You Don\'t Make any Orders',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// Fourth tab >>> settings
                  fourthScreenSettings(),
                ],
              ),
            ),
          );
        });
  }

  void _launcherUrl(int value) async {
    String url = "";
    if (value == 1) {
      url = "https://wa.me/+201212183908";
    } else if (value == 2) {
      url = "https://www.linkedin.com/in/ahmed-sabry-bb2110250";
    } else if (value == 3) {
      url = "https://t.me/ahmedsabrysaad";
    } else if (value == 4) {
      url = "mailto:elsaleh103@gmail.com";
    }
    final Uri uri = Uri.parse(url);
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw "can\,t launch url";
    }
  }

  Widget firstPageHomeScreen() =>
      CustomScrollView(physics: const BouncingScrollPhysics(), slivers: [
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
                AppLocalizations.of(context)!.most_order_text,
                style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 25.0,
                    fontWeight: FontWeight.bold),
              ),
              Icon(
                IconBroken.Arrow___Down_2,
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
                        AppLocalizations.of(context)!.most_order_text,
                        style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 25.0),
                      ),
                      Icon(
                        IconBroken.Arrow___Up_2,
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

        ///carouserSlider with stream
        SliverToBoxAdapter(
          child: StreamBuilder(
            ///add id s
            stream: MyDataBase.getPopularRealCollection(
                FirebaseConstants.saudiArabiaID, FirebaseConstants.gadaId),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text(snapshot.error.toString()),
                );
              } else if (snapshot.hasData) {
                var categories =
                    snapshot.data?.docs.map((doc) => doc.data()).toList();

                return categories!.isEmpty
                    ? Padding(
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
                              child: Container(
                                color: Colors.grey[200],
                              ),
                            );
                          },
                          itemCount: 4,
                        ),
                      )
                    : CarouselSlider.builder(
                        itemCount: categories.length,
                        itemBuilder: (context, index, realIndex) {
                          return PoPularProductWidget(categories[index],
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
                AppLocalizations.of(context)!.category,
                style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 25.0,
                    fontWeight: FontWeight.bold),
              ),
              Icon(
                IconBroken.Arrow___Down_2,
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
                        AppLocalizations.of(context)!.category,
                        style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 25.0,
                            fontWeight: FontWeight.bold),
                      ),
                      Icon(
                        IconBroken.Arrow___Up_2,
                        color: AppColors.primary,
                      ),
                      const Spacer(),
                      SpinKitDancingSquare(
                        size: 30,
                        itemBuilder: (BuildContext context, int index) {
                          return DecoratedBox(
                            decoration: BoxDecoration(color: AppColors.primary),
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
          child: StreamBuilder(
            ///add id s
            stream: MyDataBase.getCategoriesList(
                FirebaseConstants.saudiArabiaID, FirebaseConstants.gadaId),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text(snapshot.error.toString()),
                );
              } else if (snapshot.hasData) {
                var categories =
                    snapshot.data?.docs.map((doc) => doc.data()).toList();

                return categories!.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                            mainAxisSpacing: 5.0,
                            crossAxisSpacing: 10,
                            height: 70,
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
                              child: Container(
                                color: Colors.grey[200],
                              ),
                            );
                          },
                          itemCount: 8,
                        ),
                      )
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                          height: 80,
                          crossAxisCount: 4,
                          mainAxisSpacing: 10.0,
                          crossAxisSpacing: 1.0,
                        ),
                        itemBuilder: (_, index) {
                          return CategoryWidget(
                            categories[index],
                            index: index,
                          );
                        },
                        itemCount: categories.length,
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
                AppLocalizations.of(context)!.special_offers,
                style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 25.0,
                    fontWeight: FontWeight.bold),
              ),
              Icon(
                IconBroken.Arrow___Down_2,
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
                        AppLocalizations.of(context)!.special_offers,
                        style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 25.0,
                            fontWeight: FontWeight.bold),
                      ),
                      Icon(
                        IconBroken.Arrow___Up_2,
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
                    FirebaseConstants.saudiArabiaID, FirebaseConstants.gadaId)
                .snapshots(),
            builder: (buildContext, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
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

              var posts = snapshot.data?.docs.map((doc) => doc.data()).toList();

              return posts!.isEmpty
                  ? Padding(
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
                    )
                  : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                          mainAxisSpacing: 5.0,
                          crossAxisSpacing: 5,
                          height: 280,
                          //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                          crossAxisCount: 2,
                        ),
                        itemBuilder: (_, index) {
                          return SpecialProductItem(
                            posts[index],
                            index: index,
                          );
                        },
                        itemCount: posts.length ,
                      ),
                    );
            },
          ),
        )
      ]);

  Widget fourthScreenSettings() => Material(
        color: Colors.white60,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ListTileTheme(
              textColor: Colors.black,
              iconColor: Colors.black,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30.0, vertical: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        

                        ListTile(
                          onTap: () {
                            navigateTo(context, const AboutUsScreen());
                          },
                          leading: const Icon(
                            IconBroken.User1,
                          ),
                          title: Text(
                            AppCubit.get(context).isArabic
                                ? 'سياسة الخصوصية'
                                : 'Privacy Policy',
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        /// language
                        ListTile(
                          onTap: () {
                            AppCubit.get(context).changeAppLanguage();
                          },
                          leading: Icon(
                            Icons.language_outlined,
                            color: Colors.black.withOpacity(0.8),
                          ),
                          title: Row(
                            children: [
                              Text(
                                AppCubit.get(context).isArabic
                                    ? 'اللغة :'
                                    : 'Language :',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(
                                width: 10.0,
                              ),
                              Text(
                                AppCubit.get(context).isArabic
                                    ? 'English'
                                    : 'العربية',
                                style: TextStyle(
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        ///contact us
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Row(
                            children: [
                              SpinKitDancingSquare(
                                size: 25,
                                itemBuilder: (BuildContext context, int index) {
                                  return const DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(
                                width: 30.0,
                              ),
                              Text(
                                AppCubit.get(context).isArabic
                                    ? 'تواصل معنا'
                                    : 'Contact us',
                                style: kBodyText.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontSize: 20.0),
                              ),
                              const Spacer(),
                              const Icon(IconBroken.Arrow___Down_2)
                            ],
                          ),
                        ),

                        ListTile(
                          onTap: () {
                            _launcherUrl(4);
                          },
                          leading: const Icon(
                            IconlyBroken.message,
                          ),
                          title: Text(
                            AppCubit.get(context).isArabic
                                ? 'البريد الألكتروني'
                                : 'Email',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        /*
                    ///whatsapp
                    ListTile(
                      onTap: () {
                        _launcherUrl(1);
                      },
                      leading: const Icon(
                        IconBroken.Call,
                      ),
                      title: Text(
                        AppCubit.get(context).isArabic
                            ? 'واتس اب'
                            : 'WhatsApp',
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    ///telegram
                    ListTile(
                      onTap: () {
                        _launcherUrl(3);
                      },
                      leading: const Icon(
                        IconBroken.Send,
                      ),
                      title: Text(
                        AppCubit.get(context).isArabic
                            ? 'تليجرام'
                            : 'Telegram',
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                     */

                        const SizedBox(height: 16),
                        defaultLine(),
                        const SizedBox(height: 5),
                        defaultLine(),
                        const SizedBox(height: 16),

                        /*
                        ///log out
                        ListTile(
                          onTap: () {
                            DialogUtils.showMessage(
                                context, "لم يتم تسجيل الدخول ",
                                posActionTitle: 'تسجيل الدخول', posAction: () {
                              navigateAndFinish(context, LoginScreen());
                            }, negActionTitle: 'ليس الان', negAction: () {});
                          },
                          leading: const Icon(
                            IconBroken.Logout,
                          ),
                          title: Text(
                            AppCubit.get(context).isArabic
                                ? 'تسجيل الخروج'
                                : 'Logout',
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        //الخطوط
                        const SizedBox(height: 16),
                        defaultLine(),
                        const SizedBox(height: 5),
                        defaultLine(),
                        const SizedBox(height: 16),
                        const SizedBox(height: 16),

                         */
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}


