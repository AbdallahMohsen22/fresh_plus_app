import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/database/my_database.dart';
import 'package:new_fresh_plus/presentation/admin_screens/manage_sub_products/sub_product_item.dart';
import '../../../core/utils/app_colors.dart';
import '../../cubit/app_cubit/home_cubit.dart';
import '../../models/models/categories_models/categories_model.dart';
import '../../models/models/categories_models/sub_cat_model.dart';
import '../../models/models/products_models/product_model.dart';
import '../../widget/sliver_gridview.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import 'add_sub_product_screen.dart';

class ShowAdminSubCatProduct extends StatefulWidget {
  String countryId;
  String cityId;
  Categories categories;
  SubCategories subCat;

  ShowAdminSubCatProduct(
      {required this.subCat,
      required this.categories,
      required this.countryId,
      required this.cityId});

  @override
  State<ShowAdminSubCatProduct> createState() => _ShowAdminSubCatProductState();
}

class _ShowAdminSubCatProductState extends State<ShowAdminSubCatProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      floatingActionButton: FloatingActionButton.extended(
        heroTag: "btn1",
        backgroundColor: AppColors.primary,
        shape:  StadiumBorder(
          side: BorderSide(color: AppColors.primary, width: 4),
        ),
          onPressed: () {
            navigateTo(
                context,
                AddSubCatProducts(
                  countryId: widget.countryId,
                  cityId: widget.cityId,
                  category: widget.categories,
                  subCat: widget.subCat,
                ));
          },
        label: Text(
          AppCubit.get(context).isArabic
              ? "اضافة منتج جديد"
              : 'Add New Product',
          style: const TextStyle(
              color: Colors.white,
              fontSize: 15.0,
              fontWeight: FontWeight.bold),
        ),
        icon: const Icon(
          IconlyBold.paper_plus,
          color: Colors.white,
          size: 30,
        ),
      ),


      appBar: AppBar(
        title: Text('${widget.categories.arabicName}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            const Text('Add Products In Sub Categorie'),
            const SizedBox(
              height: 15,
            ),
            Expanded(
                child: StreamBuilder<QuerySnapshot<ProductModel>>(
              stream: MyDataBase.getProductSubCatCollection(widget.countryId,
                      widget.cityId, widget.categories.id!, widget.subCat.id!)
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

                var posts =
                    snapshot.data?.docs.map((doc) => doc.data()).toList();

                return GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                    mainAxisSpacing: 4.0,
                    crossAxisSpacing: 2,
                    height:250,
                    crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 6 :(MediaQuery.of(context).size.width > 850) ? 4: 2,
                  ),
                  itemBuilder: (_, index) {
                    return SubProductItemAdmin(
                      countryId: widget.countryId,
                      cityId: widget.cityId,
                      categories: widget.categories,
                      product: posts![index],
                      subCat: widget.subCat,
                    );
                  },
                  itemCount: posts?.length ?? 0,
                );
              },
            )

                /*
              StreamBuilder<QuerySnapshot<Task>>(
                stream: MyDataBase.getTasksRealTimeUpdate(),
                builder: (buildContext ,snapshot){
                  if(snapshot.connectionState==ConnectionState.waiting){
                    return Center(child: CircularProgressIndicator(),);
                  }
                  if(snapshot.hasError){
                    return Center(child: Column(
                      children: [
                        Text('Error Loading Tasks ,'
                            'Try again Later') ,

                      ],
                    ),);
                  }
                  var tasks =snapshot.data?.docs.map((doc) =>doc.data()).toList();

                  return ListView.builder(
                    itemBuilder: (_,index){
                      return TaskItem(tasks![index]);
                  },
                    itemCount: tasks?.length ?? 0,
                  );
                },
              )

                 */
                ),
            const SizedBox(
              height: 15.0,
            ),
          ],
        ),
      ),
    );
  }
}
