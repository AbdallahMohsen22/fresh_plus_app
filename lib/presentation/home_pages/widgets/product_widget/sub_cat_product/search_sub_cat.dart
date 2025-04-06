import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/presentation/home_pages/widgets/product_widget/sub_cat_product/product_sub_cat_item.dart';
import 'package:new_fresh_plus/presentation/widget/sliver_gridview.dart';

import '../../../../../../../core/utils/constants.dart';
import '../../../../../../../core/utils/icon_brocken.dart';
import '../../../../../database/my_database.dart';
import '../../../../cubit/app_cubit/home_cubit.dart';
import '../../../../models/models/categories_models/categories_model.dart';
import '../../../../models/models/categories_models/sub_cat_model.dart';
import '../../../../models/models/products_models/product_model.dart';



class SearchSubProduct extends SearchDelegate{
  Categories category;
  SubCategories subCat;

  SearchSubProduct({required this.category,required this.subCat});
  @override
  // TODO: implement searchFieldDecorationTheme
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(onPressed: (){
        showResults(context);
      },
          icon: const Icon(
            Icons.search, size: 25,
          )
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(onPressed: (){

      Navigator.of(context).pop();
    },
        icon: const Icon(
          Icons.clear, size: 25,
        )
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child:  StreamBuilder<QuerySnapshot<ProductModel>>(
        stream: AppCubit.get(context).isArabic
            ? MyDataBase.getSearchArabicProductSubCatRealCollection(
            SharedData.user!.countryId!,
            SharedData.user!.cityID!,
            category.id!,
            subCat.id!,
            query)
            : MyDataBase.getSearchEnglishProductSubCatRealCollection(
            SharedData.user!.countryId!,
            SharedData.user!.cityID!,
            category.id!,
            subCat.id!,
            query),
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

          return posts!.isEmpty
              ? const Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(30.0),
                child: Column(
                  children: [
                    Icon(
                      IconBroken.Search,
                      color: Colors.green,
                      size: 50,
                    ),
                    Text(
                      'No Results Found ',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          )
              : GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
             SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
              mainAxisSpacing: 5.0,
              crossAxisSpacing: 5,
              height: 280,
              //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
              crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 6 :(MediaQuery.of(context).size.width > 850) ? 4: 2,
            ),
            itemBuilder: (_, index) {
              return SubProductItem(
                index: index,
                product: posts[index],
                categories: category,
                subCat: subCat,
              );
            },
            itemCount: posts.length ,
          );
        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Center(child: Text('suggetion'));
  }

}
