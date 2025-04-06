import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../../../core/utils/date_utils.dart';
import '../../../database/my_database.dart';
import '../../models/models/order_model/list_order_model.dart';
import '../../models/models/products_models/product_model.dart';
import 'material_widgets/default_line_widget.dart';

class ReceiptScreen extends StatefulWidget {
  final OrderListModel orderListModel;
  ReceiptScreen({required this.orderListModel});
  @override
  State<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends State<ReceiptScreen> {
  String timeValue = '11 AM';
  var timeController = TextEditingController();
  List<String> timeList = [
    '11 AM',
    '12 PM',
    '1 PM',
    '2 PM',
    '3 PM',
    '4 PM',
    '5 PM',
  ];

  @override
  Widget build(BuildContext context) {
/*
    String sourceCollectionPath = '${MyUser.collectionName}/${SharedData.user!.id}/${OrderModel.collectionName}';
    String destinationCollectionPath = '${MyUser.collectionName}/${SharedData.user!.id}/${WishlistProductModel.collectionName}';
    String sourceCollectionPath2 ='${MyUser.collectionName}/${SharedData.user!.id}/${OrderModel.collectionName}';

    String destinationCollectionPathAdminOrder = ''
        '${CountriesModel.collectionName}/${SharedData.user!.countryId}/${CitiesModel.collectionName}/${SharedData.user!.cityID}/${OrderModel.collectionName}';

 */

    return Scaffold(
      //backgroundColor: Colors.transparent,
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: StreamBuilder<QuerySnapshot<ProductModel>>(
          stream: MyDataBase.getOrderCollections().snapshots(),
          builder: (buildContext, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: SpinKitCubeGrid(
                  size: 15,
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
            double totalScores = 0.0;
            double delivery = 20.0;

            posts!.forEach((item) {
              //getting the key direectly from the name of the key
              totalScores += double.parse(item.totalPrice!);
              if (totalScores >= 249) {
                delivery = 0.0;
              }
            });

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Center(
                        child: Text(
                      'الفاتوره',
                    )),
                    const SizedBox(
                      height: 10.0,
                    ),
                    //---
                    const Row(
                      children: [
                        Text("اسم الجهة: ",
                          style: TextStyle(
                            fontSize: 15.0,
                          ),
                        ),
                        Spacer(),
                        Text("فرش بلس",
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold
                          ),),

                      ],
                    ),
                    const SizedBox(
                      height: 4.0,
                    ),
                    const Row(
                      children: [
                        Text("الرقم الضريبي: ",
                          style: TextStyle(
                            fontSize: 15.0,
                          ),
                        ),
                        Spacer(),
                        Text("3021078072",
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold
                          ),),

                      ],
                    ),
                    const SizedBox(
                      height: 4.0,
                    ),
                    const Row(
                      children: [
                        Text("السجل التجاري: ",
                          style: TextStyle(
                            fontSize: 15.0,
                          ),
                        ),
                        Spacer(),
                        Text("4030189110",
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold
                          ),),

                      ],
                    ),
                    const SizedBox(
                      height: 14.0,
                    ),
                    defaultGreenLine(),
                    const SizedBox(
                      height: 5.0,
                    ),
                    defaultGreenLine(),
                    const SizedBox(
                      height: 10.0,
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      children: [
                        const Text(
                          'اسم العميل :',
                          style: TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Text(
                          widget.orderListModel.userName!,
                          style: const TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      children: [
                        const Text(
                          ' الدفع :',
                          style: TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Text(
                          widget.orderListModel.isPaid!,
                          style: const TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      children: [
                        const Text(
                          'رقم الهاتف :',
                          style: TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Text(
                          widget.orderListModel.userPhone!,
                          style: const TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      children: [
                        const Text(
                          'عنوان العميل :',
                          style: TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Text(
                          widget.orderListModel.address!,
                          style: const TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      children: [
                        const Text(
                          'تم طلبها في يوم :',
                          style: TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Text(
                          MyDateUtils.formatTaskDate(
                              widget.orderListModel.dayOfOrder!),
                          style: const TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      children: [
                        const Text(
                          'يوم المحدد لاستلام الأوردر:',
                          style: TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Spacer(),
                        const SizedBox(
                          width: 15.0,
                        ),
                        Text(
                          MyDateUtils.formatTaskDate(
                              widget.orderListModel.dateTime!),
                          style: const TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      children: [
                        const Text(
                          'رقم الفاتوره :',
                          style: TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Text(
                          '${widget.orderListModel.orderNumber!}',
                          style: const TextStyle(
                              fontSize: 15.0, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    defaultGreenLine(),
                    const SizedBox(
                      height: 5.0,
                    ),
                    defaultGreenLine(),
                    const SizedBox(
                      height: 10.0,
                    ),
                    const Row(
                      children: [
                        Text(
                          '"المنتج" ',
                          style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.green),
                        ),
                        Spacer(),
                        Text(
                          '"الكميه" ',
                          style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.green),
                        ),
                        Spacer(),
                        Text(
                          '"السعر " ',
                          style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.green),
                        ),
                      ],
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        return Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${widget.orderListModel.productsList![index].arabicName} :',
                                style: const TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.bold),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${widget.orderListModel.productsList![index].size} ${widget.orderListModel.productsList![index].unit}',
                              style: const TextStyle(fontSize: 12.0),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Spacer(),
                            Padding(
                              padding: const EdgeInsets.only(right: 5.0),
                              child: Text(
                                widget.orderListModel.productsList![index]
                                            .priceDes != ''
                                    ? ' ${(double.parse(widget.orderListModel.productsList![index].priceDes)*double.parse( widget.orderListModel.productsList![index].size)).toStringAsFixed(4)} ${widget.orderListModel.productsList![index].arabicCoin}'
                                    : '${(double.parse(widget.orderListModel.productsList![index].price) * double.parse(widget.orderListModel.productsList![index].size)).toStringAsFixed(4)} ${widget.orderListModel.productsList![index].arabicCoin}',

                                style: const TextStyle(fontSize: 13.0),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        );
                      },
                      itemCount: widget.orderListModel.productsList?.length,
                    ),
                    const SizedBox(
                      height: 20.0,
                    ),
                    defaultGreenLine(),
                    const SizedBox(
                      height: 10.0,
                    ),
                    defaultGreenLine(),
                    const SizedBox(
                      height: 20.0,
                    ),
                    Row(
                      children: [
                        const Text(
                          'السعر قبل الضريبه : ',
                          style: TextStyle(fontSize: 15.0),
                        ),
                        const Spacer(),
                        Text(
                        widget.orderListModel.priceWithoutTax!,
                          style: const TextStyle(fontSize: 15.0),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Text(
                          'الضريبه علي المبيعات : ',
                          style: TextStyle(fontSize: 15.0),
                        ),
                        const Spacer(),
                        Text(
                          widget.orderListModel.salesTax!,
                          style: const TextStyle(fontSize: 15.0),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        const Text(
                          'رسوم التوصيل :',
                          style: TextStyle(fontSize: 15.0),
                        ),
                        const Spacer(),
                        Text(
                          ' ${delivery.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 15.0),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 25.0,
                    ),
                    Center(
                      child: Column(
                        children: [
                          const Text(
                            'اﻷجمالي النهائي شامل التوصيل والضريبه ',
                            style:
                                TextStyle(fontSize: 15.0, color: Colors.green),
                          ),
                          const SizedBox(
                            height: 10.0,
                          ),
                          Text(
                            (double.parse(widget.orderListModel.orderTotalPrice!) + delivery).toStringAsFixed(2),
                            style: const TextStyle(
                                fontSize: 20.0, color: Colors.black),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    defaultGreenLine(),
                    const SizedBox(
                      height: 10,
                    ),
                    defaultGreenLine(),
                    const SizedBox(
                      height: 20,
                    ),
                    QrImageView(
                      data: widget.orderListModel.orderNumber.toString(),
                      version: QrVersions.auto,
                      size: 150.0,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
  void showTaskDatePicker() async {
    var userSelectedDate = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime.now().add(const Duration(days: 1)),
        lastDate: DateTime.now().add(const Duration(days: 365)));

    if (userSelectedDate == null) {
      return;
    }
    setState(() {
      selectedDate = userSelectedDate;
    });
  }
}
