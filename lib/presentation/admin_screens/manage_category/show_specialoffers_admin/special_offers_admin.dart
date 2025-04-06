import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/presentation/admin_screens/manage_category/show_specialoffers_admin/special_product_admin_item.dart';
import '../../../../database/my_database.dart';
import '../../../models/models/products_models/product_model.dart';

class ShowSpecialOffersAdmin extends StatefulWidget {
  String countryId;
  String cityId;
  ShowSpecialOffersAdmin(this.countryId, this.cityId);
  @override
  State<ShowSpecialOffersAdmin> createState() => _ShowSpecialOffersAdminState();
}

class _ShowSpecialOffersAdminState extends State<ShowSpecialOffersAdmin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: StreamBuilder<QuerySnapshot<ProductModel>>(
        stream: MyDataBase.getSpecialOffersCollection(
                widget.countryId, widget.cityId)
            .snapshots(),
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
                  Text('Loading Error... ,'
                      'Try Again Later '),
                ],
              ),
            );
          }

          var posts = snapshot.data?.docs.map((doc) => doc.data()).toList();

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 4.0,
              crossAxisSpacing: 2,
              childAspectRatio: 1 / 1.30,
              crossAxisCount: 2,
            ),
            itemBuilder: (_, index) {
              return SpecialProductAdminItem(
                  posts![index], widget.countryId, widget.cityId);
            },
            itemCount: posts?.length ?? 0,
          );
        },
      ),
    );
  }
}
