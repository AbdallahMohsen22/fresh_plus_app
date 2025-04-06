import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/presentation/admin_screens/oreder_admin/widget_for_orders_details.dart';

import '../../../../../../core/utils/icon_brocken.dart';

import '../../../core/utils/date_utils.dart';
import '../../../database/my_database.dart';
import '../../cubit/app_cubit/home_cubit.dart';
import '../../models/models/order_model/list_order_model.dart';
import '../../widget/sliver_gridview.dart';
import 'order_admin_item_widget.dart';

class SupplyOrders extends StatefulWidget {

  var selectedDate;
  String countryId;
  String cityId;


  SupplyOrders({required this.selectedDate,required this.countryId, required this.cityId});
  @override
  State<SupplyOrders> createState() => _SupplyOrdersState();
}

class _SupplyOrdersState extends State<SupplyOrders> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'اوامر التوريد ليوم ${ MyDateUtils.formatTaskDate(widget.selectedDate)}'
          ),
          bottom:
            TabBar(
              labelStyle: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold
              ),
              labelColor: Colors.white,
              isScrollable: false,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorColor: Colors.transparent,
              unselectedLabelColor: Colors.black,
              unselectedLabelStyle: const TextStyle(
                  fontSize: 14.0, fontWeight: FontWeight.bold,
              ),
              tabs: [
                Tab(
                    text: AppCubit.get(context).isArabic
                        ? 'الاساسي'
                        : 'Basic',

                ),
                Tab(
                    text: AppCubit.get(context).isArabic
                        ? 'اوامر التوريد'
                        : 'Supply orders',

                ),

              ],
            ),

        ),
        body: TabBarView(
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: StreamBuilder<QuerySnapshot<OrderListModel>>(
                stream: MyDataBase.getAdminTestOrderList(
                    widget.countryId, widget.cityId, widget.selectedDate),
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
                          Text('Error Loading Tasks ,'
                              'Try again Later'),
                        ],
                      ),
                    );
                  }

                  var tasks = snapshot.data?.docs.map((doc) => doc.data()).toList();

                  return tasks!.isEmpty
                      ? const Center(
                    child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          Icon(
                            IconBroken.Paper,
                            size: 150,
                            color: Colors.green,
                          ),
                          SizedBox(
                            height: 20.0,
                          ),
                          Text(
                            'No Orders Today',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                      : Column(
                    children: [
                      Expanded(
                        child: GridView.builder(
                          itemBuilder: (_, index) {
                            return OrderAdminItem(
                              orders: tasks[index],
                            );
                          },
                          physics: const BouncingScrollPhysics(),
                          itemCount: tasks.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                          mainAxisSpacing: 4.0,
                          crossAxisSpacing: 2,
                          height: 120,
                          crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 4 :(MediaQuery.of(context).size.width > 850) ? 2: 1,
                        ),

                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: StreamBuilder<QuerySnapshot<OrderListModel>>(
                stream: MyDataBase.getAdminTestOrderList(
                    widget.countryId, widget.cityId, widget.selectedDate),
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
                          Text('Error Loading Tasks ,'
                              'Try again Later'),
                        ],
                      ),
                    );
                  }

                  var tasks = snapshot.data?.docs.map((doc) => doc.data()).toList();

                  return tasks!.isEmpty
                      ? const Center(
                    child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          Icon(
                            IconBroken.Paper,
                            size: 150,
                            color: Colors.green,
                          ),
                          SizedBox(
                            height: 20.0,
                          ),
                          Text(
                            'No Orders Today',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                      : GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                      mainAxisSpacing: 4.0,
                      crossAxisSpacing: 2,
                      height: 700,
                      crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 4 :(MediaQuery.of(context).size.width > 850) ? 2: 1,
                    ),
                    itemBuilder: (_, index) {
                      return OrdersDetailsWidgets(
                        orders: tasks[index],
                      );
                    },
                    physics: const BouncingScrollPhysics(),
                    itemCount: tasks.length,
                  );
                },
              ),
            ),


          ],

        ),

      ),
    );
  }
}
