import 'package:flutter/material.dart';
import 'package:new_fresh_plus/presentation/admin_screens/manage_product/show_product_admins.dart';
import '../../../database/my_database.dart';
import '../../models/models/categories_models/categories_model.dart';
import '../../widget/sliver_gridview.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';

class ShowCatToAddNewProducts extends StatefulWidget {
  String countyId;
  String cityId;

  ShowCatToAddNewProducts({required this.countyId, required this.cityId});

  @override
  State<ShowCatToAddNewProducts> createState() =>
      _ShowCatToAddNewProductsState();
}

class _ShowCatToAddNewProductsState extends State<ShowCatToAddNewProducts> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Category'),
            Expanded(
              child: StreamBuilder(
                ///add ids
                stream: MyDataBase.getCategoriesList(
                    widget.countyId, widget.cityId),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(snapshot.error.toString()),
                    );
                  } else if (snapshot.hasData) {
                    var categories =
                        snapshot.data?.docs.map((doc) => doc.data()).toList();
                    return GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                              crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 6 :(MediaQuery.of(context).size.width > 850) ? 5: 3,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              height: 70.0),
                      itemBuilder: (_, index) {
                        return CategoryAddProductWidget(
                          categories[index],
                          countryId: widget.countyId,
                          cityId: widget.cityId,
                        );
                      },
                      itemCount: categories!.length,
                    );

                    /*
                      ListView.builder(
                        physics: BouncingScrollPhysics(),
                        scrollDirection:Axis.horizontal,
                        itemBuilder: (_,index){
                          //return CategorySmallItem();
                          return CategoryWidget(categories[index]);
                        },
                        //separatorBuilder: (_,index) =>SizedBox(width: 5.0,),
                        itemCount: categories!.length);

                       */
                  } else {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                },
              ),
            ),
            const SizedBox(
              height: 20.0,
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryAddProductWidget extends StatefulWidget {
  String countryId;
  String cityId;
  Categories category;
  CategoryAddProductWidget(
    this.category, {
    required this.countryId,
    required this.cityId,
  });

  @override
  State<CategoryAddProductWidget> createState() =>
      _CategoryAddProductWidgetState();
}

class _CategoryAddProductWidgetState extends State<CategoryAddProductWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        /*
        Navigator.pushNamed(context, ChatThread.routeName,
            arguments: room
        );

         */
        navigateTo(context,
            ShowAdminProduct(widget.category, widget.countryId, widget.cityId));
      },
      child: Card(
        color: Colors.grey[200],
        elevation: 3,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),

        /**
            Expanded(
            child: Image.asset(
            'assets/images/categories_images/${widget.category.catId}.png',

            fit: BoxFit.cover,
            width: 100,
            height: 80,
            ),
            ),
            SizedBox(
            height: 8.0,
            ),
         **/

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Text(
              '${widget.category.arabicName}',
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w500),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }
}
