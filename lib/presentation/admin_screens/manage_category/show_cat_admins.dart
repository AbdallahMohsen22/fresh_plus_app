import 'package:flutter/material.dart';
import '../../../database/my_database.dart';
import '../../home_pages/widgets/category_widget/add_category_item.dart';
import '../../widget/sliver_gridview.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import 'cat_admin_widget.dart';

class ShowCatAdmin extends StatefulWidget {
  String countyId;
  String cityId;
  ShowCatAdmin({required this.countyId, required this.cityId});
  @override
  State<ShowCatAdmin> createState() => _ShowCatAdminState();
}

class _ShowCatAdminState extends State<ShowCatAdmin> {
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
                AddCategoryScreen(
                  countyId: widget.countyId,
                  cityId: widget.cityId,
                ));
          }),
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            /*
            InkWell(
              onTap: () {
                navigateTo(context,
                    ShowSpecialOffersAdmin(widget.countyId, widget.cityId));
              },
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text('Special Offers'),
                      Spacer(),
                      Icon(Icons.edit),
                    ],
                  ),
                ),
              ),
            ),

             */
            StreamBuilder(
              ///add id s
              stream:
                  MyDataBase.getCategoriesList(widget.countyId, widget.cityId),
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
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                        mainAxisSpacing: 4.0,
                        crossAxisSpacing: 5,
                        height:120 ,
                        crossAxisCount: 2,
                      ),
                      itemBuilder: (_, index) {
                        //return CategorySmallItem();
                        return CategoryAdminWidget(
                          category: categories[index],
                          countryId: widget.countyId,
                          cityId: widget.cityId,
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
