import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/utils/hex_color.dart';
import '../../models/models/order_model/list_order_model.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import 'details_order_admin_items.dart';

class OrderAdminItem extends StatefulWidget {
  OrderListModel orders;
  OrderAdminItem({required this.orders});
  @override
  State<OrderAdminItem> createState() => _OrderAdminItemState();
}

class _OrderAdminItemState extends State<OrderAdminItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        navigateTo(
            context,
            OrderAdminDetailScreen(
              orders: widget.orders,
            ));
        //showCustomDialog();
      },
      child: Card(
        elevation: 2,
        color: Colors.grey[200],
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Center(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12),
                        topLeft: Radius.circular(12))),
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Text(
                      widget.orders.userName ?? '',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17.0,
                          fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      widget.orders.time ?? '',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13.0,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      width: 15.0,
                    ),
                    Text(
                      '${widget.orders.productsList!.length} items',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13.0,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    const Text('Go To User Location'),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        goToUserLocationOnMap();
                      },
                      icon: const Icon(
                        IconlyBroken.location,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> goToUserLocationOnMap() async {
    String googleUrl =
        'https://www.google.com/maps/search/?api=1&query=${widget.orders.latitude!},${widget.orders.longitude!}';
    final Uri uri = Uri.parse(googleUrl);
    print(widget.orders.longitude);
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw "can\,t launch url";
    }
    /*
    if (await canLaunchUrl(

        Uri.parse(googleUrl))) {
      await canLaunchUrl(Uri.parse(googleUrl));
    } else {
      throw 'Could not open the map.';
    }

     */
  }

  void showCustomDialog() {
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
              child: OrderAdminDetailScreen(
                orders: widget.orders,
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
}
