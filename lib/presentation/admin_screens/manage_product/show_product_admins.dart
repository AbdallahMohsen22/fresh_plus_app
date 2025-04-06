import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/presentation/admin_screens/manage_product/product_item_admin.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../database/my_database.dart';
import '../../cubit/app_cubit/home_cubit.dart';
import '../../models/models/categories_models/categories_model.dart';
import '../../models/models/products_models/product_model.dart';
import '../../widget/sliver_gridview.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import '../manage_sub_products/sub_cat_for_prod_admin_widget.dart';
import 'add_product_screen/add_product_item_screen.dart';

class ShowAdminProduct extends StatefulWidget {
  String countryId;
  String cityId;
  Categories categories;
  ShowAdminProduct(this.categories, this.countryId, this.cityId);

  @override
  State<ShowAdminProduct> createState() => _ShowAdminProductState();
}

class _ShowAdminProductState extends State<ShowAdminProduct> {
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
          navigateTo(context, AddProductsScreen(
            countryId: widget.countryId,
            cityId: widget.cityId,
            category: widget.categories,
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
            SizedBox(
              height: 70,
              child: StreamBuilder(
                ///add id s
                stream: MyDataBase.getSubCategoriesList(
                    widget.countryId, widget.cityId, widget.categories.id!),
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
                          return SubCatWidgetForProducts(
                            category: widget.categories,
                            countryId: widget.countryId,
                            cityId: widget.cityId,
                            subCat: categories[index],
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
              height: 25,
            ),
            const Text('Add Products In Main Categorie'),
            const SizedBox(
              height: 15,
            ),
            Expanded(
                child: StreamBuilder<QuerySnapshot<ProductModel>>(
              stream: MyDataBase.getProductRealCollection(
                      widget.countryId, widget.cityId, widget.categories.id!),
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
                    posts?.sort((a, b) => a.quantity!.compareTo(b.quantity!));

                return GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                    mainAxisSpacing: 4.0,
                    crossAxisSpacing: 2,
                    height: 270,
                    crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 6 :(MediaQuery.of(context).size.width > 850) ? 4: 2,
                  ),
                  itemBuilder: (_, index) {
                    return ProductItemAdmin(widget.countryId, widget.cityId,
                        posts![index], widget.categories);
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
