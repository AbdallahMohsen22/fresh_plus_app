import 'package:flutter/material.dart';

import '../../../../../../core/utils/date_utils.dart';
import '../../models/models/order_model/list_order_model.dart';
import '../../widget/widgets/material_widgets/default_line_widget.dart';

class OrdersDetailsWidgets extends StatefulWidget {
  OrderListModel orders;

  OrdersDetailsWidgets({required this.orders});

  @override
  State<OrdersDetailsWidgets> createState() => _OrdersDetailsWidgetsState();
}

class _OrdersDetailsWidgetsState extends State<OrdersDetailsWidgets> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: Colors.black,
          ),
          borderRadius: BorderRadius.circular(20.0), //<-- SEE HERE
        ),
        child: Padding(
            padding: const EdgeInsets.all(10.0),
            child:SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                  mainAxisSize:MainAxisSize.min,

                  children: [
                    const Center(child: Text('أمر توريد')),
                    const SizedBox(
                      height: 20.0,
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
                      ],
                    ),
                    ListView.builder(
                      shrinkWrap: true,

                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder:(BuildContext context, int index){
                        return Row(

                          children: [

                            Expanded(
                              child: Text( '${widget.orders.productsList?[index].arabicName} :',
                                style: const TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.bold
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Spacer(),
                            Text( '${widget.orders.productsList?[index].size} ${widget.orders.productsList?[index].unit}',
                              style: const TextStyle(
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.bold
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),

                            /*
                          Spacer(),
                          Expanded(
                            child: Text( '${widget.orders.productsList?[index].totalPrice} ج.م ',
                              style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                           */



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
                            double.parse( widget.orders.orderTotalPrice!) >= 249 ?
                             widget.orders.orderTotalPrice! :'${double.parse(widget.orders.orderTotalPrice! )+20 } ' ,
                            style: const TextStyle(

                                fontSize: 20.0,
                                color: Colors.black
                            ),)

                        ],
                      ),
                    ),
                  ]),

            )),
      ),
    );
  }
}
