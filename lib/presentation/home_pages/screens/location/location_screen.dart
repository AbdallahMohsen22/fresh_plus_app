import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/core/spacing.dart';
import 'package:new_fresh_plus/core/utils/app_colors.dart';
import 'package:new_fresh_plus/presentation/cubit/app_cubit/home_cubit.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../core/utils/constants.dart';
import '../../../../database/my_database.dart';
import '../../../widget/widgets/material_widgets/navigate_widget.dart';
import '../main_screens/main_home_screen.dart';
import 'my_location_provider.dart';

class LocationScreen extends StatefulWidget {

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {


  MyLocationProvider myLocationProvider=MyLocationProvider();
  // CameraPosition routePosition=const CameraPosition(
  //     target: LatLng(30.0361927, 31.1994004),
  //   zoom: 15,

  // );





  @override
  void initState() {
    super.initState();
    myLocationProvider.requestService();
    myLocationProvider.requestPermission();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // floatingActionButton: ElevatedButton(
      //   onPressed: (){
      //     getUserLocation();
      //     Constants.showToast(msg: 'تم الحصول على الموقع بنجاح');
      //   },
      //   child: const Text(
      //     'Get My Location'
      //   ),
      // ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body:  Center(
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
      
      
      //  Column(
      //   mainAxisAlignment: MainAxisAlignment.center,
      //   children: [
      //     // Expanded(
      //     //   child: GoogleMap(
      //     //     mapType: MapType.satellite,
      //     //     initialCameraPosition: routePosition,
      //     //     onMapCreated: (GoogleMapController controller) {
      //     //       //_controller.complete(controller);
      //     //     },
      //     //     myLocationEnabled: true,
      //     //     myLocationButtonEnabled: true,
      //     //     compassEnabled: true,
      //     //     onTap: (latlng){
      //     //       print(latlng);
      //     //     },
      //     //   ),
      //     // ),
        
      //     Expanded(
      //       child :
      // Icon(
      //        IconlyBroken.location,
      //        size: 250,
      //        color: Colors.black,
      //       )
      //     )
        
      //   ],
      // ),
    );
  }



  void getUserLocation()async{
    debugPrint("************** start ************");
    var locationData= await myLocationProvider.getLocation();
    debugPrint("************** complete get location ************");
    //print(locationData?.latitude);
    //print(locationData?.longitude);
    await MyDataBase.updateUserClass(SharedData.user!, fullName: SharedData.user!.fullName!, email: SharedData.user!.email!,
        phoneNumber: SharedData.user!.phoneNumber!, address: SharedData.user!.address!,
        lat: locationData!.latitude, long: locationData.longitude,
    );
    Constants.showToast(msg: 'تم الحصول على الموقع بنجاح');
    navigateAndFinish(context, const MainHomeScreen());
    /*
    myLocationProvider.trackUserLocation().listen((newLocation) {
      print(newLocation?.latitude);
      print(newLocation?.longitude);
    });

     */

  }
}
