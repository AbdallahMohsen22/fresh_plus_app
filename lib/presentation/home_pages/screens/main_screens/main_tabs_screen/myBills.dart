import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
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
import '../../../widgets/material_widgets/navigate_widget.dart';
import '../../../../../../../core/utils/date_utils.dart';
import '../../../widgets/product_widget/my_orders_details.dart';
import 'package:url_launcher/url_launcher.dart';

class MyBills extends StatefulWidget {
  final String countryId;
  final String cityId;
  MyBills({required this.countryId, required this.cityId});
  State<MyBills> createState() => _MyBillsState();
}

void _launcherUrl(int value) async {
  String url = "";
  if (value == 1) {
    //url = "https://wa.me/+966590300672";
    url = "tel://+966590300672";
  }
  else if (value == 2) {
    url = "https://freshplus-sa.com/";
  } else if (value == 3) {
    url = "https://freshplus-sa.com/";
  } else if (value == 4) {
    url = "mailto:info@FreshPlus-sa.com";
  }else if (value == 5) {
    url = "https://eauthenticate.saudibusiness.gov.sa/certificate-details";
  }

  final Uri uri = Uri.parse(url);
  if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw "can\,t launch url";
  }
}

class _MyBillsState extends State<MyBills> {

  final List<Map<String, String>> contactNumbers = [
    {'number': '0123456789', 'label': 'Customer Service 1'},
    // {'number': '0987654321', 'label': 'Customer Service 2'},
    // {'number': '0555555555', 'label': 'Customer Service 3'}, //ali
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(

          body: Column(children: [
            Expanded(
                child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: StreamBuilder<QuerySnapshot<OrderListModel>>(
                stream: MyDataBase.getUserTestOrderList(
                    widget.countryId, widget.cityId),
                builder: (buildContext, snapshot) {
                  if(snapshot.connectionState==ConnectionState.waiting){
                    return  Center(child: SpinKitCubeGrid(
                      size: 15,
                      itemBuilder: (BuildContext context, int index) {
                        return const DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.black,
                          ),
                        );
                      },
                    ),);
                  }
                  if(snapshot.hasError){
                    return const Center(child: Column(
                      children: [
                        Text('Loading Error... ,'
                            'Try Again Later ') ,

                      ],
                    ),);
                  }

                  var tasks =
                      snapshot.data?.docs.map((doc) => doc.data()).toList();

                  return tasks!.isEmpty
                      ? Center(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: Column(
                              children: [
                                const Icon(
                                  IconlyBold.paper,
                                  size: 150,
                                  color: Colors.black,
                                ),
                                const SizedBox(
                                  height: 20.0,
                                ),
                                Text(
                                  AppCubit.get(context).isArabic
                                      ? 'لم يتم طلب اي طلبات'
                                      : 'You Don\'t Make any Orders',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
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
                            Container(
                              margin: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: ElevatedButton(
                                //onPressed: _showContactDialog,
                                onPressed: (){
                                  _launcherUrl(1);
                                },
                                style: ButtonStyle(
                                  backgroundColor: WidgetStateProperty.all<Color>(AppColors.primary),
                                  padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
                                     EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
                                  ),
                                ),
                                child:   Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(AppCubit.get(context).isArabic ? ' لإلغاء الطلب' : 'Contact Us to Cancel Order',
                                        style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white)),
                                    const SizedBox(width: 5,),
                                    const Icon(Icons.phone, color: AppColors.hint),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: ListView.builder(
                                itemBuilder: (_, index) {
                                  return Container(
                                    margin: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Slidable(
                                      startActionPane: ActionPane(
                                          motion: const DrawerMotion(),
                                          extentRatio: 0.25,
                                          children: [
                                            SlidableAction(
                                              onPressed: (context) {
                                                deleteTask(tasks[index].id!,
                                                    tasks[index].dateTime!);
                                              },
                                              backgroundColor: Colors.red,
                                              label:
                                                  AppCubit.get(context).isArabic
                                                      ? 'حذف'
                                                      : 'Delete',
                                              icon: Icons.delete,
                                              borderRadius: BorderRadius.only(
                                                topLeft: AppCubit.get(context)
                                                        .isArabic
                                                    ? const Radius.circular(0.0)
                                                    : const Radius.circular(
                                                        18.0),
                                                bottomLeft: AppCubit.get(
                                                            context)
                                                        .isArabic
                                                    ? const Radius.circular(0.0)
                                                    : const Radius.circular(
                                                        18.0),
                                                topRight: AppCubit.get(context)
                                                        .isArabic
                                                    ? const Radius.circular(
                                                        18.0)
                                                    : const Radius.circular(
                                                        0.0),
                                                bottomRight:
                                                    AppCubit.get(context)
                                                            .isArabic
                                                        ? const Radius.circular(
                                                            18.0)
                                                        : const Radius.circular(
                                                            0.0),
                                              ),
                                            )
                                          ]),
                                      child: InkWell(
                                        onTap: () {
                                          print(tasks[index].dateTime);
                                          print(
                                              DateTime.now().extractDateOnly());
                                          navigateTo(
                                              context,
                                              MyOrdersReceipt(
                                                dateTime:tasks[index].dateTime! ,
                                                  orders:
                                                      tasks[index]));
                                        },
                                        child: Column(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.only(
                                                  bottom: 8,
                                                  right: 15,
                                                  left: 8),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                  color: AppColors.primary),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(20.0),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        const Text(
                                                          'رقم الفاتوره في يوم الطلب:',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 15.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        const Spacer(),
                                                        const SizedBox(
                                                          width: 15.0,
                                                        ),
                                                        Text(
                                                          '${tasks[index].orderNumber}',
                                                          style: const TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 13.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        )
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        const Text(
                                                          'عدد المنتجات المطلوبة :',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 15.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        const Spacer(),
                                                        const SizedBox(
                                                          width: 15.0,
                                                        ),
                                                        Text(
                                                          '${tasks[index].productsList!.length} items',
                                                          style: const TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 13.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        )
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        const Text(
                                                          'يوم طلب المنتج :',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 15.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        const Spacer(),
                                                        const SizedBox(
                                                          width: 15.0,
                                                        ),
                                                        Text(
                                                          MyDateUtils
                                                              .formatTaskDate(
                                                                  tasks[index]
                                                                      .dayOfOrder!),
                                                          style: const TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 13.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        )
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        const Text(
                                                          'يوم المحدد لاستلام المنتج :',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 15.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        const Spacer(),
                                                        const SizedBox(
                                                          width: 15.0,
                                                        ),
                                                        Text(
                                                          MyDateUtils
                                                              .formatTaskDate(
                                                                  tasks[index]
                                                                      .dateTime!),
                                                          style: const TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 13.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        )
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                physics: const BouncingScrollPhysics(),
                                itemCount: tasks.length,
                              ),
                            ),
                          ],
                        );
                },
              ),
            )),
          ]),
        );
      },
    );
  }

  // Show contact dialog
  void _showContactDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          AppCubit.get(context).isArabic
              ? 'اتصل بنا لإلغاء الطلب'
              : 'Contact Us to Cancel Order',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: contactNumbers.map((contact) => ListTile(
            leading: const Icon(Icons.phone, color: Colors.green),
            title: Text(contact['label']!),
            subtitle: Text(contact['number']!),
          )).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
                AppCubit.get(context).isArabic ? 'إغلاق' : 'Close',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 18.sp
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Add phone call function
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      Constants.showToast(
        msg: AppCubit.get(context).isArabic
            ? 'لا يمكن فتح تطبيق الهاتف'
            : 'Could not launch phone app',
      );
    }
  }

  void deleteTask(String orderId, DateTime dateTime) {
    if (DateTime.now().isBefore(dateTime.subtract(const Duration(hours: 2)))) {
      DialogUtils.showMessage(
          context,
          AppCubit.get(context).isArabic
              ? 'هل انت متاكد من حذف هذا الطلب؟'
              : 'Are you sure you want to delete order ?',
          posActionTitle: AppCubit.get(context).isArabic ? "نعم" : "yes",
          posAction: () async {
        final navigator = Navigator.of(context);

        DialogUtils.showLoading(context, 'Loading ... ');

        await MyDataBase.deleteOrderProduct(
            orderId, SharedData.user!.countryId!, SharedData.user!.cityID!);

        navigator.pop();
        DialogUtils.showMessage(
            context,
            AppCubit.get(context).isArabic
                ? 'تم حذف الطلب بنجاح'
                : 'Order Deleted Successfully',
            posActionTitle: 'ok ');
      },
          negActionTitle: AppCubit.get(context).isArabic ? "الغاء" : 'Cancel',
          negAction: () {});
    } else {
      DialogUtils.showMessage(
          context,
          AppCubit.get(context).isArabic
              ? 'عذرا لا يمكن الغاء طلبك لانه تم ادراكه ف طلباتنا, يرجى العلم انه يمكنك الغاء الطلب في اي يوم قبل يوم استلامك قبل الساعه\n 5 مساءً '
              : 'Sorry, your order cannot be cancelled, because it has been recognized in our orders. Please note that you can cancel the order on any day, one day before the day you receive it before\n 5Pm.',
          posActionTitle: AppCubit.get(context).isArabic ? 'نعم' : 'ok ');
    }
  }
}
