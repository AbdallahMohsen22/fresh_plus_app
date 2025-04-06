import 'dart:collection';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/database/my_database.dart';
import 'package:new_fresh_plus/presentation/admin_screens/oreder_admin/sub_cat_tems.dart';

import '../../models/models/order_model/list_order_model.dart';
import '../../models/models/products_models/product_model.dart';
import '../../widget/widgets/material_widgets/default_line_widget.dart';

import '../../../../../../core/utils/icon_brocken.dart';


class AdminShowTheSumOfOrdersInCat extends StatefulWidget {
  var selectedDate;
  String countryId;
  String categoryId;
  String cityId;
  AdminShowTheSumOfOrdersInCat(
      {required this.selectedDate,
      required this.countryId,
      required this.cityId,
      required this.categoryId});
  @override
  State<AdminShowTheSumOfOrdersInCat> createState() =>
      _AdminShowTheSumOfOrdersInCatState();
}

class _AdminShowTheSumOfOrdersInCatState
    extends State<AdminShowTheSumOfOrdersInCat> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 20.0),
          child: Text(
            'جميع منتجات اليوم في هذا القسم',
            style: TextStyle(
              color: Colors.green,
            ),
          ),
        ),
        SizedBox(
          height: 70,
          child: StreamBuilder(
            ///add id s
            stream: MyDataBase.getSubCategoriesList(
                widget.countryId, widget.cityId, widget.categoryId),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text(snapshot.error.toString()),
                );
              } else if (snapshot.hasData) {
                var categories =
                    snapshot.data?.docs.map((doc) => doc.data()).toList();
                return ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, index) {
                      //return CategorySmallItem();
                      return OrderSubCatItem(
                        categoryId: widget.categoryId,
                        countryId: widget.countryId,
                        cityId: widget.cityId,
                        subCat: categories[index],
                        selectedDate: widget.selectedDate,
                      );
                    },
                    //separatorBuilder: (_,index) =>SizedBox(width: 5.0,),
                    itemCount: categories!.length);
              } else {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
            },
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Expanded(
            child: Padding(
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

              List<dynamic> products =
                  getAllProductsFromOrderListsWithoutRepeatingIds(tasks!);

              return tasks.isEmpty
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
                            child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: products[index].categoryId ==
                                          widget.categoryId &&
                                      products[index].subCategoryId == ''
                                  ? Column(
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              products[index].arabicName,
                                              style: const TextStyle(fontSize: 15.0),
                                            ),
                                            const Spacer(),
                                            Text(
                                              '${products[index].size}',
                                              style: const TextStyle(fontSize: 15.0),
                                            ),
                                            Text(
                                              ' \t ${products[index].unit}',
                                              style: const TextStyle(fontSize: 15.0),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 7.0,
                                        ),
                                        defaultLine(),
                                      ],
                                    )
                                  : Container(),
                            );
                          },
                        )),
                      ],
                    );
            },
          ),
        ))
      ]),
    );
  }

  List<ProductModel> getAllProductsFromOrderListsWithoutRepeatingIds(
      List<OrderListModel> orderLists) {
    Set<String> productIds = HashSet();
    List<ProductModel> products = [];

    for (OrderListModel orderList in orderLists) {
      for (ProductModel product in orderList.productsList!) {
        String productId = product.id!;
        if (!productIds.contains(productId)) {
          products.add(product);
          productIds.add(productId);
        } else {
          for (int i = 0; i < products.length; i++) {
            if (products[i].id == productId) {
              products[i].size = '${double.parse(products[i].size!) + double.parse(product.size!)}';
              break;
            }
          }
        }
      }
    }

    return products;
  }
}
