import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../../../core/utils/date_utils.dart';
import '../../../models/models/order_model/list_order_model.dart';
import '../../widgets/material_widgets/default_line_widget.dart';

class MyOrdersReceipt extends StatefulWidget {
  final OrderListModel orders;
  final DateTime dateTime;
  MyOrdersReceipt({required this.orders, required this.dateTime});
  @override
  State<MyOrdersReceipt> createState() => _MyOrdersReceiptState();
}

class _MyOrdersReceiptState extends State<MyOrdersReceipt> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: IconButton(onPressed: (){
            Navigator.pop(context);
          },  icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ))
          ),

        body: Padding(
            padding: const EdgeInsets.all(10.0),
            child:SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                  mainAxisSize:MainAxisSize.min,

                  children: [
                    Center(child: Text(
              DateTime.now().isBefore(widget.dateTime.subtract(const Duration(hours: 2))) ? 'الطلب تحت التنفيذ':"الفاتوره"),
        ),
                    const SizedBox(
                      height: 20.0,
                    ),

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
                    Row(
                      children: [

                        const Text("اسم العميل: ",
                          style: TextStyle(
                            fontSize: 15.0,
                          ),
                        ),
                        const Spacer(),
                        Text(widget.orders.userName!,
                          style: const TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold
                          ),),

                      ],
                    ),
                    const SizedBox(
                      height: 4.0,
                    ),
                    Row(
                      children: [

                        const Text("رقم الهاتف : ",
                          style: TextStyle(
                            fontSize: 15.0,
                          ),
                        ),
                        const Spacer(),
                        Text(widget.orders.userPhone!,
                          style: const TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold
                          ),),

                      ],
                    ),
                    const SizedBox(
                      height: 4.0,
                    ),
                    Row(
                      children: [

                        const Text("منطقه العميل: ",
                          style: TextStyle(
                            fontSize: 15.0,
                          ),
                        ),
                        const Spacer(),
                        Text('${
                            widget.orders.address
                        }',
                          style: const TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold
                          ),),

                      ],
                    ),
                    const SizedBox(
                      height: 4.0,
                    ),

                    Row(
                      children: [
                        const Text('يوم طلب المنتج :',
                          style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Spacer(),
                        const SizedBox(
                          width: 15.0,
                        ),
                        Text(
                          MyDateUtils.formatTaskDate(widget.orders.dayOfOrder!),
                          style: const TextStyle(
                              fontSize: 13.0,
                              fontWeight: FontWeight.bold

                          ),

                        )
                      ],
                    ),
                    const SizedBox(
                      height: 4.0,
                    ),
                    Row(
                      children: [
                        const Text('يوم المحدد لاستلام المنتج :',
                          style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Spacer(),
                        const SizedBox(
                          width: 15.0,
                        ),
                        Text(
                          MyDateUtils.formatTaskDate(widget.orders.dateTime!),
                          style: const TextStyle(
                              fontSize: 13.0,
                              fontWeight: FontWeight.bold

                          ),

                        )
                      ],
                    ),

                    /*
              Row(
                children: [

                  Text("تاريخ الفاتوره : ",
                    style: TextStyle(
                      fontSize: 15.0,
                    ),
                  ),
                  Spacer(),
                  Text('${
                      MyDateUtils.formatTaskDate(widget.orders.dateTime!)
                  }',
                    style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold
                    ),),

                ],
              ),

               */
                    const SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      children: [

                        const Text("رقم الفاتوره : ",
                          style: TextStyle(
                            fontSize: 15.0,
                          ),
                        ),
                        const Spacer(),
                        Text('${
                            widget.orders.orderNumber
                        }',
                          style: const TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold
                          ),),

                      ],
                    ),
                    const SizedBox(
                      height: 10.0,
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
                        Text('"المنتج" ',
                          style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.green
                          ),),
                        Spacer(),
                        Text('"الكميه" ',
                          style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.green
                          ),),
                        Spacer(),
                        Text('"السعر" ',
                          style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.green
                          ),),


                      ],
                    ),
                    ListView.builder(
                      shrinkWrap: true,

                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder:(BuildContext context, int index){
                        return Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${widget.orders.productsList![index].arabicName} :',
                                style: const TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.bold),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${widget.orders.productsList![index].size} ${widget.orders.productsList![index].unit}',
                              style: const TextStyle(fontSize: 12.0),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Spacer(),
                            Padding(
                              padding: const EdgeInsets.only(right: 5.0),
                              child: Text(
                                widget.orders.productsList![index]
                                    .priceDes !=
                                    ''
                                    ? ' ${(double.parse(widget.orders.productsList![index].priceDes) * double.parse(widget.orders.productsList![index].size)).toStringAsFixed(4)}  ${widget.orders.productsList![index].arabicCoin}'
                                    : '${(double.parse(widget.orders.productsList![index].price) * double.parse(widget.orders.productsList![index].size)).toStringAsFixed(4)}  ${widget.orders.productsList![index].arabicCoin}',
                                style: const TextStyle(fontSize: 13.0),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        );

                      },
                      itemCount: widget.orders.productsList?.length,
                    ),
                    const SizedBox(height: 20.0,),

                    defaultGreenLine(),
                    const SizedBox(height: 10.0,),
                    defaultGreenLine(),
                    const SizedBox(height: 20.0,),
                    Row(
                      children: [
                        const Text(
                          'السعر قبل الضريبه : ',
                          style: TextStyle(fontSize: 15.0),
                        ),
                        const Spacer(),
                        Text(
                          widget.orders.priceWithoutTax!,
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
                          widget.orders.salesTax!,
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
                          ' ${widget.orders.deliveryPrice}',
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
                            style: TextStyle(
                                fontSize: 15.0,
                                color: Colors.green
                            ),

                          ),
                          const SizedBox(
                            height: 10.0,
                          ),
                          Text(
                            double.parse(widget.orders.orderTotalPrice!) >= 249 ?
                            widget.orders.orderTotalPrice! :'${double.parse(widget.orders.orderTotalPrice! ) +20 } ' ,
                            style: const TextStyle(
                              fontSize: 20.0,
                              color: Colors.black
                          ),)

                        ],
                      ),
                    ),
                    QrImageView(
                  data: widget.orders.orderNumber.toString(),
                  version: QrVersions.auto,
                  size: 150.0,
                ),
                  ]),

            )));
  }
}
