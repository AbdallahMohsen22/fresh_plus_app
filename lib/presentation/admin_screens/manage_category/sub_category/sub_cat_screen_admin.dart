import 'package:flutter/material.dart';
import 'package:new_fresh_plus/presentation/admin_screens/manage_category/sub_category/sub_cat_item.dart';
import '../../../../database/my_database.dart';
import '../../../models/models/categories_models/categories_model.dart';
import '../../../widget/sliver_gridview.dart';
import '../../../widget/widgets/material_widgets/navigate_widget.dart';
import 'add_sub_cat_screen.dart';

class ShowSubCatAdmin extends StatefulWidget {
  String countyId;
  String cityId;
  Categories category;

  ShowSubCatAdmin(
      {required this.countyId, required this.cityId, required this.category});
  @override
  State<ShowSubCatAdmin> createState() => _ShowSubCatAdminState();
}

class _ShowSubCatAdminState extends State<ShowSubCatAdmin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.green,
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.0))),
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
          onPressed: () {
            navigateTo(
                context,
                AddSubCatScreen(
                  countyId: widget.countyId,
                  cityId: widget.cityId,
                  category: widget.category,
                ));
          }),
      appBar: AppBar(
        title: Text(widget.category.arabicName!),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            StreamBuilder(
              ///add id s
              stream: MyDataBase.getSubCategoriesList(
                  widget.countyId, widget.cityId, widget.category.id!),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Text(snapshot.error.toString()),
                  );
                } else if (snapshot.hasData) {
                  var categories =
                      snapshot.data?.docs.map((doc) => doc.data()).toList();
                  return GridView.builder(
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                        mainAxisSpacing: 4.0,
                        crossAxisSpacing: 5,
                        height: 100,
                        crossAxisCount: 2,
                      ),
                      itemBuilder: (_, index) {
                        //return CategorySmallItem();
                        return SubCategoryAdminWidget(
                          category: widget.category,
                          countryId: widget.countyId,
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
          ],
        ),
      ),
    );
  }
}
