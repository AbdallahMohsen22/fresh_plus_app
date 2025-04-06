import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/presentation/cubit/app_cubit/home_cubit.dart';
import '../../../core/utils/app_colors.dart';
import '../../../database/my_database.dart';
import '../../models/models/products_models/product_model.dart';
import '../../widget/sliver_gridview.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import 'awamer_eltowrid.dart';
import 'cat_admin_order.dart';
import 'filter/date_filter_data.dart';
import 'all_orders_for_day.dart';

class ShowAdminOrder extends StatefulWidget {
  final String countryId;
  final String cityId;
  ShowAdminOrder({required this.countryId, required this.cityId});
  State<ShowAdminOrder> createState() => _ShowAdminOrderState();
}

class _ShowAdminOrderState extends State<ShowAdminOrder> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadTask();
  }

  var selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(

        ),
        body: SingleChildScrollView(
          child: Column(
              children: [
                ///date
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
              child: 
              EasyInfiniteDateTimeLine(
                focusDate: selectedDate,
                firstDate: DateTime.now().subtract(const Duration(days: 365)),
                lastDate: DateTime.now().add(const Duration(days: 365)),
                onDateChange: (date) {
                  setState(() {
                    selectedDate = date;
                  });
                },
                locale: AppCubit.get(context).isArabic?'ar': 'en',
                activeColor: AppColors.primary,
                dayProps: const EasyDayProps(
                  todayHighlightStyle: TodayHighlightStyle.withBackground,
                  todayHighlightColor: Color(0xffE1ECC8),
                ),
              )


              // CalendarTimeline(
                // initialDate: selectedDate,
                // firstDate: DateTime.now().subtract(const Duration(days: 365)),
                // lastDate: DateTime.now().add(const Duration(days: 365)),
                // onDateSelected: (date) {
                //   setState(() {
                //     selectedDate = date;
                //   });
              //   },
              //   leftMargin: 20,
              //   monthColor: Colors.black,
              //   dayColor: Colors.black,
              //   activeDayColor: Colors.white,
              //   activeBackgroundDayColor: AppColors.primary,
              //   dotsColor: Colors.white,
              //   selectableDayPredicate: (date) => true,
              //   locale: 'en_ISO',
              // ),
            ),
            ///cat
            const Text('All Orders in All Categories'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: StreamBuilder(
                ///add id s
                stream:
                    MyDataBase.getCategoriesList(widget.countryId, widget.cityId),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(snapshot.error.toString()),
                    );
                  } else if (snapshot.hasData) {
                    var categories =
                        snapshot.data?.docs.map((doc) => doc.data()).toList();

                    return categories!.isEmpty
                        ? Center(
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: const EdgeInsets.all(30.0),
                                child: Column(
                                  children: [
                                    SpinKitDancingSquare(
                                      size: 30,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return const DecoratedBox(
                                          decoration: BoxDecoration(
                                            color: Colors.black,
                                          ),
                                        );
                                      },
                                    ),
                                    const Text(
                                      'No Categories yet',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                              crossAxisCount: 4,
                              mainAxisSpacing: 10.0,
                              crossAxisSpacing: 1.0,
                              height: 80,
                            ),
                            itemBuilder: (_, index) {
                              return CatAdminOrderItem(
                                categories[index],
                                countryId: widget.countryId,
                                cityId: widget.cityId,
                                selectedDate: selectedDate,
                              );
                            },
                            itemCount: categories.length ,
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
            const SizedBox(
              height: 30,
            ),
            const Text('User Orders For The Day'),
                const SizedBox(
                  height: 30,
                ),

               ///3 buttons
               Padding(
                 padding: const EdgeInsets.all(30.0),
                 child: Column(
                   children: [
                     SizedBox(
                       width: double.infinity,
                       child: FloatingActionButton.extended(
                         heroTag: "btn1",
                         label: const Text('اظهار اوامر التوريد لهذا اليوم'),
                         backgroundColor: AppColors.primary,
                         icon: const Icon( // <-- Icon
                           Icons.shopping_cart_rounded,
                           size: 24.0,
                         ),
                         onPressed: () {
                           navigateTo(context, SupplyOrders( selectedDate: selectedDate, countryId: widget.countryId, cityId:widget.cityId,) );
                         },
                       ),
                     ),
                     const SizedBox(
                       height: 30,
                     ),
                     SizedBox(
                       width: double.infinity,
                       child: FloatingActionButton.extended(
                         heroTag: "btn2",
                         label: const Text('اظهار جميع المنجات لهذا اليوم'),
                         backgroundColor: AppColors.primary,
                         icon: const Icon(
                           IconlyBold.paper,
                           size: 24.0,
                         ),
                         onPressed: () {
                           navigateTo(
                               context,
                               AdminShowAllOrdersForDay(
                                 selectedDate: selectedDate,
                                 countryId: widget.countryId,
                                 cityId: widget.cityId,
                               ));
                         },
                       ),
                     ),
                     const SizedBox(
                       height: 30,
                     ),
                     SizedBox(
                       width: double.infinity,
                       child: FloatingActionButton.extended(
                         heroTag: "btn3",
                         label: const Text('اظهار المنجات لمده معينه'), // <-- Text
                         backgroundColor: AppColors.primary,
                         icon: const Icon( // <-- Icon
                           Icons.filter_list_rounded,
                           size: 24.0,
                         ),
                         onPressed: () {
                           navigateTo(
                               context,
                               DateFilterData(
                                 countryId: widget.countryId,
                                 cityId: widget.cityId,
                               ));
                         },
                       ),
                     ),
                   ],
                 ),
               )






              ]),
        ),
      ),
    );
  }

  void loadTask() async {
    List<ProductModel> products = [];
    products = await MyDataBase.getTasks(
        selectedDate, widget.countryId, widget.cityId);
    setState(() {});
  }
}
