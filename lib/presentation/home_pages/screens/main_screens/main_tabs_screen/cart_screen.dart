import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/core/spacing.dart';
import '../../../../../../../config/base/dialog_utils.dart';
import '../../../../../../../core/utils/constants.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../database/my_database.dart';
import '../../../../cubit/app_cubit/home_cubit.dart';
import '../../../../cubit/app_cubit/home_states.dart';
import '../../../../models/models/order_model/list_order_model.dart';
import '../../../../models/models/products_models/product_model.dart';
import '../../../../widget/sliver_gridview.dart';
import '../../../../widget/widgets/receipt_screen.dart';
import '../../../widgets/material_widgets/navigate_widget.dart';
import '../../../../../../../core/utils/date_utils.dart';
import '../../../../../../../core/utils/hex_color.dart';
import '../../../widgets/product_items/order_product_item.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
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
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Text(AppCubit.get(context).isArabic ? 'السلة' : 'The Cart'),
                const SizedBox(
                  width: 10.0,
                ),
                const Icon(Icons.shopping_cart)
              ],
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              children: [
                Expanded(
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

                      var posts =
                          snapshot.data?.docs.map((doc) => doc.data()).toList();
                      int totalScores = 0;
                      // double totalScores2 = 0.0;

                      posts!.forEach((item) {
                        //getting the key direectly from the name of the key
                        totalScores += double.parse(item.totalPrice!).round();
                        // totalScores2 = double.parse(item.price!) *
                        //     double.parse(item.size!);
                      });
                      return posts.isEmpty
                          ? Center(
                              child: SingleChildScrollView(
                                  physics: const BouncingScrollPhysics(),
                                  child: Column(
                                    children: [
                                      const Icon(
                                        Icons.shopping_cart_rounded,
                                        size: 150,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(
                                        height: 20.0,
                                      ),
                                      Text(
                                        AppCubit.get(context).isArabic
                                            ? "اضف بعض المنتجات الى حقيبتك"
                                            : 'Add Some Products To Your Bag',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 25,
                                        ),
                                      ),
                                    ],
                                  )))
                          : SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                                      mainAxisSpacing: 10.0,
                                      crossAxisSpacing: 10,
                                      height: height(context) * 0.3,
                                      //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                                      crossAxisCount: (MediaQuery.of(context)
                                                  .size
                                                  .width >
                                              1200)
                                          ? 6
                                          : (MediaQuery.of(context).size.width >
                                                  850)
                                              ? 4
                                              : 2,
                                    ),
                                    itemBuilder: (_, index) {
                                      return OrderProductItem(
                                        posts[index],
                                        index: index,
                                      );
                                    },
                                    itemCount: posts.length,
                                  ),
                                  const SizedBox(
                                    height: 20.0,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        AppCubit.get(context).isArabic
                                            ? 'اليوم المحدد :'
                                            : 'Delivery day:',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: AppColors.primary,
                                            fontSize: 17.0),
                                      ),
                                      const Spacer(),
                                      InkWell(
                                        onTap: () {
                                          showTaskDatePicker();
                                        },
                                        child: Text(
                                          MyDateUtils.formatTaskDate(
                                              selectedDate),
                                          style: TextStyle(
                                              fontSize: 18.0,
                                              color: Theme.of(context)
                                                  .primaryColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 10.0,
                                  ),
                                  DropdownButtonFormField<String>(
                                      style:
                                          const TextStyle(color: Colors.white),
                                      decoration: InputDecoration(
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                vertical: 20),
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(20.0)),
                                        labelText:
                                            AppCubit.get(context).isArabic
                                                ? 'اختر وقت التسليم'
                                                : 'Choose Delivery Time',
                                        labelStyle: const TextStyle(
                                            color: Colors.green),
                                        hintStyle:
                                            const TextStyle(color: Colors.grey),
                                        prefixIcon: const Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20),
                                          child: Icon(
                                            IconlyBroken.times_quare,
                                            color: Colors.green,
                                            size: 20,
                                          ),
                                        ),
                                      ),
                                      value: timeValue,
                                      items: timeList.map((cat) {
                                        return DropdownMenuItem<String>(
                                            value: cat,
                                            child: Row(
                                              children: [
                                                Text(
                                                  cat,
                                                  style: const TextStyle(
                                                      fontSize: 17.0,
                                                      color: Colors.black),
                                                ),
                                                const SizedBox(
                                                  width: 10,
                                                ),
                                              ],
                                            ));
                                      }).toList(),
                                      onChanged: (item) {
                                        if (item == null) return;
                                        setState(() {
                                          timeValue = item;
                                          timeController.text = timeValue;
                                        });
                                      }),
                                  const SizedBox(
                                    height: 10.0,
                                  ),
                                  FloatingActionButton.extended(
                                    heroTag: "btn1",
                                    backgroundColor: AppColors.primary,
                                    shape: StadiumBorder(
                                      side: BorderSide(
                                          color: AppColors.primary, width: 4),
                                    ),
                                    onPressed: () {
                                      ///work to copy all doc
                                      ///MyDataBase.copyAllDocuments(sourceCollectionPath, destinationCollectionPathAdminOrder);

                                      DialogUtils.showMessage(
                                          context,
                                          AppCubit.get(context).isArabic
                                              ? 'تاكد من انك اضفت كل المنتجات التي ترغب بها \n هل انت متاكد من طلب هذه المنتجات ؟'
                                              : 'Make sure you have added all the products you want \n Are you sure to order these products?',
                                          posActionTitle:
                                              AppCubit.get(context).isArabic
                                                  ? 'نعم'
                                                  : 'yes', posAction: () async {
                                        // OrderListModel orderList =
                                        //     OrderListModel(
                                        //   address: SharedData.user!.address,
                                        //   userName: SharedData.user!.fullName,
                                        //   userPhone:
                                        //       SharedData.user!.phoneNumber,
                                        //   dateTime: selectedDate,
                                        //   longitude: SharedData.user!.longitude,
                                        //   latitude: SharedData.user!.latitude,
                                        //   orderTotalPrice: "$totalScores",
                                        //   priceWithoutTax:
                                        //       "${(((totalScores * 100) / 115)).toStringAsFixed(3)}",
                                        //   salesTax:
                                        //       "${((totalScores) - ((totalScores * 100) / 115)).toStringAsFixed(3)}",
                                        //   dayOfOrder: DateTime.now(),
                                        //   deliveryPrice:
                                        //       totalScores <= 249 ? "20" : "0",
                                        //   productsList: posts,
                                        //   userId: SharedData.user!.id,
                                        //   time: timeController.text == ""
                                        //       ? '11 AM'
                                        //       : timeController.text,
                                        //   commercialRecord: "4030189110",
                                        //   taxNumber: "3021078072",
                                        //   isPaid: "تم الدفع",
                                        // );

                                        // لم يتم الدفع
                                        OrderListModel notPaidOrderList =
                                        OrderListModel(
                                          address: SharedData.user!.address,
                                          userName: SharedData.user!.fullName,
                                          userPhone: SharedData.user!.phoneNumber,
                                          dateTime: selectedDate,
                                          longitude: SharedData.user!.longitude,
                                          latitude: SharedData.user!.latitude,
                                          orderTotalPrice: "$totalScores",
                                          priceWithoutTax: "${(((totalScores * 100) / 115)).toStringAsFixed(3)}",
                                          salesTax: "${((totalScores) - ((totalScores * 100) / 115)).toStringAsFixed(3)}",
                                          dayOfOrder: DateTime.now(),
                                          deliveryPrice:
                                              totalScores <= 249 ? "20" : "0",
                                          productsList: posts,
                                          userId: SharedData.user!.id,
                                          time: timeController.text == ""
                                              ? '11 AM'
                                              : timeController.text,
                                          commercialRecord: "4030189110",
                                          taxNumber: "3021078072",
                                          isPaid: "الدفع عند الاستلام",
                                        );

                                        if (DateTime.now().isBefore(
                                            selectedDate.subtract(
                                                const Duration(hours: 2)))) {
                                          DialogUtils.showMessage(
                                              context,
                                              AppCubit.get(context).isArabic
                                                  ? 'من فضلك قوم بالدفع اولا '
                                                  : 'Please Pay First',
                                              posActionTitle:
                                                  AppCubit.get(context).isArabic
                                                      ? 'الدفع الان'
                                                      : 'Pay Now',
                                              negActionTitle: AppCubit.get(
                                                          context)
                                                      .isArabic
                                                  ? "الدفع عند الاستلام "
                                                  : 'Paiement when recieving',
                                              negAction: () async {
                                            bool isSuccess = await MyDataBase
                                                .createByListOrderForAdmin(
                                                    notPaidOrderList,
                                                    SharedData.user!.countryId!,
                                                    SharedData.user!.cityID!);

                                            if (isSuccess) {


                                              Constants.showToast(
                                                  msg: AppCubit.get(context).isArabic
                                                      ? 'تم الطلب بنجاح'
                                                      : 'The request was completed successfully');

                                              navigateTo(context, ReceiptScreen(orderListModel: notPaidOrderList));

                                              /// Clear the cart
                                              await MyDataBase.clearCart();
                                            }
                                          }, posAction: () async {
                                            DialogUtils.showMessage(
                                                context,
                                                AppCubit.get(context).isArabic
                                                    ? "هذا الخيار سيتاح قريبا"
                                                    : "This option will be available soon",
                                                negActionTitle:
                                                    AppCubit.get(context)
                                                            .isArabic
                                                        ? "نعم"
                                                        : "yes");

                                            // await PaymentManager.makePayment(
                                            //     totalScores, "EGP");
                                            // await MyDataBase
                                            //     .createByListOrderForAdmin(
                                            //         orderList,
                                            //         SharedData.user!.countryId!,
                                            //         SharedData.user!.cityID!);

                                            // Constants.showToast(
                                            //     msg: AppCubit.get(context)
                                            //             .isArabic
                                            //         ? 'تم الطلب بنجاح'
                                            //         : 'The request was completed successfully');

                                            // navigateTo(
                                            //     context,
                                            //     ReceiptScreen(
                                            //         orderListModel: orderList));

                                            //showCustomDialog(orderList);
                                          });
                                        } else {
                                          DialogUtils.showMessage(
                                              context,
                                              AppCubit.get(context).isArabic
                                                  ? 'من فضلك قم بتغيير اليوم,\n يرجي العلم انه اذا كان اليوم المحدد هو الغد تاكد من استكمال طلبك قبل الساعه\n 10 مساءً '
                                                  : 'Please change the day.\n Please note that if the specified day is tomorrow, make sure to complete your Order before \n 10 p.m.',
                                              posActionTitle:
                                                  AppCubit.get(context).isArabic
                                                      ? 'نعم'
                                                      : 'ok ');
                                        }
                                      },
                                          negActionTitle:
                                              AppCubit.get(context).isArabic
                                                  ? 'لا'
                                                  : 'No',
                                          negAction: () {});
                                    },
                                    label: Text(
                                      AppCubit.get(context).isArabic
                                          ? "طلب المنتجات"
                                          : 'Order The Products',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 15.0,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    icon: const Icon(
                                      IconlyBold.document,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                  ),
                                ],
                              ),
                            );
                    },
                  ),
                ),
                const SizedBox(
                  height: 15.0,
                ),

                /*
              Container(
                width: double.infinity,
                height: 45.0,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      primary: Colors.green,
                    ),
                    onPressed: (){
                  showCustomDialog();
                }, child: Text(
                  'اطلب المنتجات'
                )),
              ),

               */
                const SizedBox(
                  height: 20.0,
                )
              ],
            ),
          ),
        );
      },
      //child:
    );
  }

  void showCustomDialog(OrderListModel orderListModel) {
    showGeneralDialog(
      context: context,
      barrierLabel: "Barrier",
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 700),
      pageBuilder: (_, __, ___) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              height: 450,
              width: double.infinity,
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  color: HexColor('D6DBDF')),
              child: ReceiptScreen(
                orderListModel: orderListModel,
              ),
            ),
          ),
        );
      },
      transitionBuilder: (_, anim, __, child) {
        Tween<Offset> tween;
        if (anim.status == AnimationStatus.reverse) {
          tween = Tween(begin: const Offset(-1, 0), end: Offset.zero);
        } else {
          tween = Tween(begin: const Offset(1, 0), end: Offset.zero);
        }

        return SlideTransition(
          position: tween.animate(anim),
          child: FadeTransition(
            opacity: anim,
            child: child,
          ),
        );
      },
    );
  }

  DateTime selectedDate = DateTime.now();
  void showTaskDatePicker() async {
    var userSelectedDate = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 3)));

    if (userSelectedDate == null) {
      return;
    }
    setState(() {
      selectedDate = userSelectedDate;
    });
  }
}
