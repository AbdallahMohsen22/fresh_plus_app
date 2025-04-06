import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:iconly/iconly.dart';



import '../../../../../database/my_database.dart';
import '../../../../cubit/app_cubit/home_cubit.dart';
import '../../../../cubit/app_cubit/home_states.dart';
import '../../../../models/models/products_models/product_model.dart';
import '../../../../widget/sliver_gridview.dart';
import '../../../widgets/product_items/wishlist_item.dart';


class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});




  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit,AppStates>(
        listener: (context,state){},
        builder: (context,state){
      return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Expanded(
                  child:

                  StreamBuilder <QuerySnapshot <ProductModel>> (
                    stream:MyDataBase.getWishlistProducts(),
                    builder: (buildContext, snapshot){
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

                      var posts=
                      snapshot.data?.docs.map((doc) => doc.data()).toList();

                      return posts!.isEmpty?
                      Center(
                        child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                          child: Column(
                            children: [
                              const Center(child:Icon(
                                IconlyBold.heart,
                                color: Colors.black,
                                size: 150.0,
                              )),

                              const SizedBox(
                                height: 20.0,
                              ),
                              Text(
                                AppCubit.get(context).isArabic?
                                "اضف بعض المنتجات الى قائمه رغباتك":'Add Some Product To your WishList ',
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
                          : GridView.builder(
                        physics:const BouncingScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                          mainAxisSpacing: 5.0,
                          crossAxisSpacing: 5,
                          height: 280,
                          //childAspectRatio:  MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height/1),
                          crossAxisCount: (MediaQuery.of(context).size.width > 1200) ? 6 :(MediaQuery.of(context).size.width > 850) ? 4: 2,
                        ),
                        itemBuilder: (_,index) {
                          return WishlistItem( posts[index],index: index,);
                        },
                        itemCount: posts.length,
                      );
                    },
                  )

              ),
              const SizedBox(
                height: 15.0,
              ),
            ],
          ),
        ),
      );
        }
    );
  }
}
