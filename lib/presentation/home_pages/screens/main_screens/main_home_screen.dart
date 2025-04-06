import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/core/spacing.dart';

import '../../../../../../core/utils/constants.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../database/my_database.dart';
import '../../../cubit/app_cubit/home_cubit.dart';
import '../../../cubit/app_cubit/home_states.dart';
import '../../../widget/widgets/material_widgets/navigate_widget.dart';
import '../location/my_location_provider.dart';
import 'main_tabs_screen/new_home.dart';
import 'main_tabs_screen/myBills.dart';
import 'main_tabs_screen/cart_screen.dart';
import 'main_tabs_screen/setting_screen.dart';
import 'main_tabs_screen/wishlist_screen.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> with TickerProviderStateMixin {


  MyLocationProvider myLocationProvider = MyLocationProvider();
  // CameraPosition routePosition = const CameraPosition(
  //   target: LatLng(30.0361927, 31.1994004),
  //   zoom: 15,
  // );

  late TabController _tabcontroller;
  @override
  void initState() {
    super.initState();
    myLocationProvider.requestService();
    myLocationProvider.requestPermission();
    _tabcontroller = TabController(vsync: this, length: 4);
    _tabcontroller.addListener(_handletabselection);
  }
  void _handletabselection() {
    setState(() {
    });
  }

  @override
  void dispose() {
    _tabcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SharedData.user?.longitude != null
        ? BlocConsumer<AppCubit, AppStates>(
            listener: (context, states) {},
            builder: (context, states) {
              // AppCubit cubit = AppCubit.get(context);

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
                          style: const TextStyle(
                              color: Colors.white, fontSize: 25.0),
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
                                ? 'فواتير'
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



                    /*
                    TabBar(
                      controller: _tabcontroller,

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

                            icon:  Icon(
                              _tabcontroller.index == 0?
                              IconlyBold.home:IconlyBroken.home,
                            )),
                        Tab(
                            text: AppCubit.get(context).isArabic
                                ? 'المفضله'
                                : 'WishList',
                            icon: Icon(
                              _tabcontroller.index == 1?
                              IconlyBold.heart:IconlyBroken.heart,
                            )),
                        Tab(
                            text: AppCubit.get(context).isArabic
                                ? 'طلباتي'
                                : 'MyOrders',
                            icon: Icon(
                              _tabcontroller.index == 2?
                              IconlyBold.paper:IconlyBroken.paper
                            )),
                        Tab(
                            text: AppCubit.get(context).isArabic
                                ? 'الاعدادات'
                                : 'Setting',
                            icon: Icon(
                              _tabcontroller.index == 3?
                              IconlyBold.setting:IconlyBroken.setting,
                            )),
                      ],
                    ),

                     */


                  ),

                  ///floating action
                  floatingActionButton: FloatingActionButton.extended(
                    heroTag: "btn1",
                    backgroundColor: Colors.white,
                    shape:  StadiumBorder(
                      side: BorderSide(color: Colors.white, width: 4),
                    ),
                    onPressed: () {
                      /// action in floating
                      navigateTo(context, const CartScreen()
                          //ShowBagScreen()
                          );
                    },
                    label: Text(
                      AppCubit.get(context).isArabic
                          ? "انهاء الطلب"
                          : 'Finish Order',
                      style:  TextStyle(
                          color:  AppColors.primary,
                          fontSize: 15.0,
                          fontWeight: FontWeight.bold),
                    ),
                    icon:  Icon(
                      Icons.shopping_cart_rounded,
                      color: AppColors.primary,
                      size: 30,
                    ),
                  ),
                  //floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,  //ali

                  body: TabBarView(
                    //controller: _tabcontroller,
                    children: [
                      ///first Tab >>> home screen
                      //firstTabHomeScreen(),
                      const NewHome(),

                      ///second tab >>> WishList Screen
                      const WishListScreen(),

                      /// third tab >>> my orders
                      MyBills(
                        countryId: SharedData.user!.countryId!,
                        cityId: SharedData.user!.cityID!,
                      ),

                      /// Fourth tab >>> settings
                      const SettingScreen()
                    ],
                  ),
                ),
              );

              ///the old design
              /*
            Scaffold(

            appBar: AppBar(
              leading: Builder(
                builder: (BuildContext context) {
                  return IconButton(
                    icon: const Icon(
                      IconBroken.More_Square,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      navigateTo(context, const NavigationDrawerWidget());
                      //Scaffold.of(context).openDrawer();
                    },
                    tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
                  );
                },),
              actions: [
                IconButton(
                    onPressed: (){
                      navigateTo(context, ShowAllOrderToMyUser(countryId: SharedData.user!.countryId!,
                        cityId: SharedData.user!.cityID!,
                      ));
                    },
                    icon: Icon(
                        IconBroken.Paper
                    ))

              ],



            ),
            body: ConditionalBuilder(
              condition: true,
              builder: (context)=>AppCubit.get(context).screens[AppCubit.get(context).currentIndex],
              fallback: (context)=>const Center(child: CircularProgressIndicator()),
            ),

            //floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            floatingActionButton: FloatingActionButton.extended(
                heroTag: "btn1",
              backgroundColor: Colors.white,
                shape: const StadiumBorder(
                  side: BorderSide(color: Colors.white , width: 4),
                ),

                onPressed: (){
                /// action in floating
                  navigateTo(context,
                      const OrderScreen()
                      //ShowBagScreen()
                  );
                },
              label: Text(
              AppCubit.get(context).isArabic?"انهاء الطلب":
              'Finish Order',
            style: TextStyle(
              color: Colors.green,
              fontSize: 15.0,
              fontWeight: FontWeight.bold
            ),
            ),
              icon: const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.green,
                size: 30,
              ),
            ),

            bottomNavigationBar: BottomAppBar(
              shape: const CircularNotchedRectangle(),
              notchMargin: 10,
              child: BottomNavigationBar(
                //backgroundColor: Colors.transparent,
                elevation: 2,

                items:  [
                  BottomNavigationBarItem(icon: const Icon(
                      IconBroken.Home
                  ),
                    label:
                    AppCubit.get(context).isArabic?'الرئيسية':'Home',
                  ),

                  /*
                  BottomNavigationBarItem(
                    icon:const Icon(
                      IconBroken.Paper,
                    ),
                    label:
                    AppCubit.get(context).isArabic?'الطلبات':'Orders',
                  ),

                   */

                  BottomNavigationBarItem(
                    icon:const Icon(
                      IconBroken.Heart,
                    ),
                    label:
                    AppCubit.get(context).isArabic?'الرغبات':'WishList',
                  ),

                  /*
                  BottomNavigationBarItem(
                    icon:const Icon(
                      IconBroken.User,
                    ),
                    label:
                    AppCubit.get(context).isArabic?'معلوماتي':'Profile',
                  ),

                   */
                ],
                type: BottomNavigationBarType.fixed,
                currentIndex: cubit.currentIndex,
                selectedItemColor: Colors.green,
                unselectedItemColor: Colors.black,
                onTap: (index){
                  AppCubit.get(context).changeIndex(index);
                },
              ),
            ),

            //drawer: NavigationDrawerWidget(),
          );

             */
            })
        : Scaffold(
            // floatingActionButton: ElevatedButton(
            //   onPressed: () async {
            //     getUserLocation();

            //     Constants.showToast(msg: 'تم الحصول على الموقع بنجاح');
            //   },
            //   child: const Text('Get My Location'),
            // ),
            // floatingActionButtonLocation:
            //     FloatingActionButtonLocation.centerDocked,
            body: 
            Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Icon(
                IconlyBroken.location,
                size: 250.w,
                color: AppColors.primary, 
               ),
               verticalSpace(10),
               GestureDetector(
                onTap: (){
                   getUserLocation();
                   Constants.showToast(msg: 'تم الحصول على الموقع بنجاح');
                },
                 child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10.r),
                 
                  ),
                   child: Text(
                    AppCubit.get(context).isArabic?"احصل علي موقعي ":"Get My Location",
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: Colors.white
                    ),
                   
                   ),
                 ),
               )
            ],
          ),
        ),
      ),
      
          //   Column(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
          //       // Expanded(
          //       //   child: GoogleMap(
          //       //     mapType: MapType.satellite,
          //       //     initialCameraPosition: routePosition,
          //       //     onMapCreated: (GoogleMapController controller) {
          //       //       //_controller.complete(controller);
          //       //     },
          //       //     myLocationEnabled: true,
          //       //     myLocationButtonEnabled: true,
          //       //     compassEnabled: true,
          //       //     onTap: (latlng) {
          //       //       print(latlng);
          //       //     },
          //       //   ),
          //       // ),
              
          //       Expanded(
          //   child : Icon(
          //    IconlyBroken.location,
          //    size: 250,
          //    color: Colors.black,
          //   )
          // )


          //     ],
          //   ),
          );
  }

  void getUserLocation() async {
    var locationData = await myLocationProvider.getLocation();
    print(locationData?.latitude);
    print(locationData?.longitude);
    MyDataBase.updateUserClass(
      SharedData.user!,
      fullName: SharedData.user!.fullName!,
      email: SharedData.user!.email!,
      phoneNumber: SharedData.user!.phoneNumber!,
      address: SharedData.user!.address!,
      lat: locationData!.latitude,
      long: locationData.longitude,
    );
    navigateAndFinish(context, const MainHomeScreen());
  }
}




