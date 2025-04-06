import 'dart:collection';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../../../../../../core/utils/icon_brocken.dart';
import '../../../../database/my_database.dart';
import '../../../models/models/order_model/list_order_model.dart';
import '../../../models/models/products_models/product_model.dart';
import '../../../widget/widgets/material_widgets/default_line_widget.dart';

class GetFilterData extends StatefulWidget {
  String countryId;
  String cityId;
  var selectedFirstDate;
  var selectedSecondDate;

  GetFilterData({required this.countryId, required this.cityId ,required this.selectedFirstDate ,required this.selectedSecondDate});
  @override
  State<GetFilterData> createState() => _GetFilterDataState();
}

class _GetFilterDataState extends State<GetFilterData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
      body: Column(
        children: [
          Expanded(
              child:
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: StreamBuilder <QuerySnapshot <OrderListModel>> (
                  stream:MyDataBase.getUserTestOrderListBetweenDays(widget.countryId, widget.cityId, widget.selectedFirstDate,widget.selectedSecondDate),
                  builder: (buildContext, snapshot){
                    if(snapshot.connectionState==ConnectionState.waiting){
                      return const Center(child: CircularProgressIndicator(),);
                    }
                    if(snapshot.hasError){
                      return const Center(child: Column(
                        children: [
                          Text('Error Loading Tasks ,'
                              'Try again Later') ,

                        ],
                      ),);
                    }

                    var tasks=snapshot.data?.docs.map((doc) => doc.data()).toList();

                    List<dynamic> products = getAllProductsFromOrderListsWithoutRepeatingIds(tasks!);



                    return tasks!.isEmpty? const Center(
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
                        : Column(children: [
                      const Row(
                        children: [
                          Expanded(child:
                          Text(
                            'المنتج',
                            style: TextStyle(
                                color: Colors.green,
                                fontSize: 17
                            ),
                          )
                          ),
                          Spacer(),

                          Expanded(child:
                          Text(
                            'السعر',
                            style: TextStyle(
                                color: Colors.green,
                                fontSize: 17
                            ),
                          )
                          ),
                          Spacer(),

                          Text(
                            'الكميه', style: TextStyle(
                              color: Colors.green,
                              fontSize: 17
                          ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      defaultLine(),
                      const SizedBox(
                        height: 5.0,
                      ),
                      defaultLine(),
                      const SizedBox(
                        height: 20.0,
                      ),
                      Expanded(
                          child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            itemCount: products.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.all(2.0),
                                child:


                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(child: Text(products[index].arabicName,
                                          style: const TextStyle(
                                              fontSize: 15.0
                                          ),
                                        ),
                                        ),
                                        const Spacer(),

                                        products[index].priceDes !=""? Text('${double.parse(products[index].size )* double.parse(products[index].priceDes)}',
                                          style: const TextStyle(
                                              fontSize: 15.0
                                          ),
                                        )
                                            :Text('${double.parse(products[index].size )* double.parse(products[index].price)}', 
                                          style: const TextStyle(
                                              fontSize: 15.0
                                          ),
                                        ),
                                        const Spacer(),
                                        Text('${products[index].size}',
                                          style: const TextStyle(
                                              fontSize: 15.0
                                          ),
                                        ),
                                        Text(' \t ${products[index].unit}',
                                          style: const TextStyle(
                                              fontSize: 15.0
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 7.0,
                                    ),
                                    defaultLine(),

                                  ],
                                ),
                              );
                            },
                          )
                      ),
                    ],
                    );
                  },
                ),
              )

          )
        ],
      ),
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
              products[i].size = "${double.parse(products[i].size!)+double.parse(product.size!)}";
              break;
            }
          }
        }
      }
    }

    return products;
  }
}
