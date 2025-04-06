import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/database/my_database.dart';
import '../../../../../../../../config/base/dialog_utils.dart';
import '../../../../../../../../core/utils/icon_brocken.dart';
import '../../../models/models/products_models/product_model.dart';



class SpecialProductAdminItem extends StatefulWidget {

  String countryId;
  String cityId;
  ProductModel product;
  SpecialProductAdminItem(this.product,this.countryId,this.cityId);

  @override
  State<SpecialProductAdminItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<SpecialProductAdminItem> {
  @override
  Widget build(BuildContext context) {
 

    return InkWell(
      onTap: (){
        ///navigateTo(context, screens);
      },
      child: Card(
        elevation: 0,
        color:Colors.transparent,
        shape: const RoundedRectangleBorder(
          side: BorderSide(
            color:Colors.black,
          ),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Center(
          child: Column(
            children: [
              Row(
                children: [
                  const Spacer(),
                  IconButton(
                      onPressed: (){
                        ///add to delete
                        DialogUtils.showMessage(context, 'هل انت متاكد من حذف هذا المنتج من العروض المميزه؟',
                            posAction: (){
                              MyDataBase.deleteSpecialProduct( widget.product.id!,widget.countryId,widget.cityId);

                            },
                            posActionTitle: 'نعم',
                            negActionTitle: 'لا',
                            negAction: (){}
                        );
                      },
                      icon: const Icon(
                          IconBroken.Delete
                      ))
                ],
              ),

              //if(widget.categories.catId=='fruitsCat')
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: SizedBox(
                  height: 100,
                  width: 100,
                  child:CachedNetworkImage(
                    imageUrl: widget.product.imageUrl!,
                    placeholder: (context, url) => const Center(
                      child: Text('Loading ...',
                        style: TextStyle(
                            color: Colors.green,
                            fontSize: 15.0
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),

                  //Image.network(widget.product.imageUrl)
                ),
              ),


              Center(
                child: Text(
                  '${widget.product.arabicName}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.0,
                    color:Colors.green,

                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                ),
              ),

              ///price
              Padding(
                padding: const EdgeInsets.symmetric(vertical:4, horizontal: 8.0),
                child: widget.product.priceDes== ""?
                Text(
                  '${widget.product.price}\$',
                  style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold
                  ),
                ): Row(
                  children: [
                    Text(
                      '${widget.product.price}\$',
                      style: new TextStyle(
                        fontSize: 15.0,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${widget.product.priceDes}\$',
                      style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold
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
}