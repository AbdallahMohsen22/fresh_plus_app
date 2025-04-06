import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:new_fresh_plus/database/my_database.dart';
import '../../models/models/categories_models/categories_model.dart';
import '../../models/models/categories_models/sub_cat_model.dart';
import '../../models/models/products_models/product_model.dart';
import '../../../../../../core/utils/constants.dart';


class EditSubProduct extends StatefulWidget {

  String countryId;
  String cityId;
  Categories categories;
  ProductModel product;
  SubCategories subCat;

  EditSubProduct ({
    required this.product,required this.categories,required this.countryId,required this.cityId,required this.subCat
  });
  @override
  State<EditSubProduct> createState() => _EditSubProductState();
}

class _EditSubProductState extends State<EditSubProduct> {


  var formKey=GlobalKey<FormState>();
  var arabicNameController =TextEditingController();
  var englishNameController =TextEditingController();
  var descriptionController =TextEditingController();
  var priceController=TextEditingController();
  var priceDesController =TextEditingController();
  var unitController =TextEditingController();

  var unitEnglishController =TextEditingController();
  var arabicCoinController =TextEditingController();
  var englishCoinController =TextEditingController();



  ///arabic unit
  late String arabicUnitDownValue;
  var arabicItems = [
    'كيلو',
    'جرام',
    'حزمة',
    'صندوق',
    'كرتون',
    'علبه',
    'حبه',
    'كيس',
  ];
  ///english unit
  late String englishUnitDownValue ;
  var englishItems = [
    'kilo',
    'gram',
    'package ',
    'box',
    'can',
    'carton',
    'grain',
    'bag',
  ];
  ///arabic coin
  late String arabicCoinDownValue ;
  var arabicCoinList = [
    'ر.س',
    'ج.م',
    'د.ا',
    'د.ك',
    'ر.ق',

  ];
  ///english coin
  late String englishCoinDownValue ;
  var englishCoinList = [
    'SAR',
    'EGP',
    'AED ',
    'KWD',
    'QAR',
  ];


  @override
  Widget build(BuildContext context) {
    arabicNameController.text=widget.product.arabicName??'';
    englishNameController.text=widget.product.englishName??'';
    descriptionController.text=widget.product.description??'';
    priceController.text="${widget.product.price}"??'';
    priceDesController.text="${widget.product.priceDes}"??'';
    arabicUnitDownValue=widget.product.unit??'';
    englishUnitDownValue=widget.product.englishUnit??'';
    arabicCoinDownValue=widget.product.arabicCoin??'';
    englishCoinDownValue=widget.product.englishCoin??'';











    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [



              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Column(
                    children: [

/*


                      ///unit
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color:Colors.black,
                            )
                        ),
                        child: DropdownButtonFormField(
                          decoration: const InputDecoration(

                            contentPadding: EdgeInsets.symmetric(vertical: 20),

                            border: InputBorder.none,
                            hintText: 'Product Unit',
                            hintStyle: TextStyle(
                                color: Colors.grey
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Icon(
                                IconBroken.Category,
                                color: Colors.green,
                                size: 20,
                              ),
                            ),
                          ),

                          // Initial Value
                          value: arabicUnitDownValue,

                          // Down Arrow Icon
                          icon: const Icon(Icons.keyboard_arrow_down),

                          // Array list of items
                          items: arabicItems.map((String items) {
                            return DropdownMenuItem(
                              value: items,
                              child: Text(items),
                            );
                          }).toList(),
                          // After selecting the desired option,it will
                          // change button value to selected value
                          onChanged: (String? newValue) {
                            setState(() {
                              arabicUnitDownValue= newValue!;
                              unitController.text=arabicUnitDownValue;
                              //print(unitController.text);
                            });
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color:Colors.black,
                            )
                        ),
                        child: DropdownButtonFormField(
                          decoration: const InputDecoration(

                            contentPadding: EdgeInsets.symmetric(vertical: 20),

                            border: InputBorder.none,
                            hintText: 'Product English Unit',
                            hintStyle: TextStyle(
                                color: Colors.grey
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Icon(
                                IconBroken.Category,
                                color: Colors.green,
                                size: 20,
                              ),
                            ),
                          ),

                          // Initial Value
                          value: englishUnitDownValue,

                          // Down Arrow Icon
                          icon: const Icon(Icons.keyboard_arrow_down),

                          // Array list of items
                          items: englishItems.map((String items) {
                            return DropdownMenuItem(
                              value: items,
                              child: Text(items),
                            );
                          }).toList(),
                          // After selecting the desired option,it will
                          // change button value to selected value
                          onChanged: (String? newValue) {
                            setState(() {
                              englishUnitDownValue = newValue!;
                              unitEnglishController.text=englishUnitDownValue;
                            });
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),

                      /// العمله
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color:Colors.black,
                            )
                        ),
                        child: DropdownButtonFormField(
                          decoration: const InputDecoration(

                            contentPadding: EdgeInsets.symmetric(vertical: 20),

                            border: InputBorder.none,
                            hintText: 'Product Arabic Coin',
                            hintStyle: TextStyle(
                                color: Colors.grey
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Icon(
                                IconBroken.Category,
                                color: Colors.green,
                                size: 20,
                              ),
                            ),
                          ),

                          // Initial Value
                          value: arabicCoinDownValue,

                          // Down Arrow Icon
                          icon: const Icon(Icons.keyboard_arrow_down),

                          // Array list of items
                          items: arabicCoinList.map((String items) {
                            return DropdownMenuItem(
                              value: items,
                              child: Text(items),
                            );
                          }).toList(),
                          // After selecting the desired option,it will
                          // change button value to selected value
                          onChanged: (String? newValue) {
                            setState(() {
                              arabicCoinDownValue = newValue!;
                              arabicCoinController.text=arabicCoinDownValue;
                            });
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      ///english coin
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color:Colors.black,
                            )
                        ),
                        child: DropdownButtonFormField(
                          decoration: const InputDecoration(

                            contentPadding: EdgeInsets.symmetric(vertical: 20),

                            border: InputBorder.none,
                            hintText: 'Product english Coin',
                            hintStyle: TextStyle(
                                color: Colors.grey
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Icon(
                                IconBroken.Category,
                                color: Colors.green,
                                size: 20,
                              ),
                            ),
                          ),

                          // Initial Value
                          value: englishCoinDownValue,

                          // Down Arrow Icon
                          icon: const Icon(Icons.keyboard_arrow_down),

                          // Array list of items
                          items: englishCoinList.map((String items) {
                            return DropdownMenuItem(
                              value: items,
                              child: Text(items),
                            );
                          }).toList(),
                          // After selecting the desired option,it will
                          // change button value to selected value
                          onChanged: (String? newValue) {
                            setState(() {
                              englishCoinDownValue = newValue!;
                              englishCoinController.text=englishCoinDownValue;

                            });
                          },
                        ),
                      ),

                      const SizedBox(
                        height: 20.0,
                      ),

                       */



                      ///full name
                      TextFormField(

                        validator: (text){
                          if(text==null || text.trim().isEmpty){
                            return 'please enter Title';
                          }
                          return null;
                        },
                        controller: arabicNameController,
                        style: const TextStyle(
                          color: Colors.black,
                        ),

                        decoration:  InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: Colors.green, // Set the color for the border
                              width: 2.0, // Set the width of the border
                            ),
                          ),
                          labelText: 'الاسم بالعربي',
                          labelStyle: const TextStyle(
                              color: Colors.green
                          ),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Icon(
                              FontAwesomeIcons.ticket,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.name,
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),

                      TextFormField(

                        validator: (text){
                          if(text==null || text.trim().isEmpty){
                            return 'please enter Title';
                          }
                          return null;
                        },
                        controller: englishNameController,
                        style: const TextStyle(
                          color: Colors.black,
                        ),

                        decoration:  InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: Colors.green, // Set the color for the border
                              width: 2.0, // Set the width of the border
                            ),
                          ),
                          labelText: 'English ',
                          labelStyle: const TextStyle(
                              color: Colors.green
                          ),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Icon(
                              FontAwesomeIcons.ticket,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.name,
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),

                      ///user name
                      TextFormField(

                        validator: (text){
                          if(text==null || text.trim().isEmpty){
                            return 'please enter description';
                          }
                          return null;
                        },

                        controller: descriptionController,
                        style: const TextStyle(
                            color: Colors.black
                        ),

                        decoration:  InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: Colors.green, // Set the color for the border
                              width: 2.0, // Set the width of the border
                            ),
                          ),

                          labelText: 'Description',
                          labelStyle: const TextStyle(
                              color: Colors.green
                          ),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Icon(
                              FontAwesomeIcons.user,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      //email
                      TextFormField(

                        validator: (text){
                          if(text==null || text.trim().isEmpty){
                            return 'please enter price';
                          }
                          return null;
                        },

                        controller: priceController,
                        style: const TextStyle(
                            color: Colors.black
                        ),

                        decoration:  InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: Colors.green, // Set the color for the border
                              width: 2.0, // Set the width of the border
                            ),
                          ),

                          labelText: 'price',
                          labelStyle: const TextStyle(
                              color: Colors.green
                          ),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Icon(
                              FontAwesomeIcons.moneyBill,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),

                      TextFormField(


                        controller: priceDesController,
                        style: const TextStyle(
                            color: Colors.black
                        ),

                        decoration:  InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: Colors.green, // Set the color for the border
                              width: 2.0, // Set the width of the border
                            ),
                          ),

                          labelText: 'PriceDes',
                          labelStyle: const TextStyle(
                              color: Colors.green
                          ),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Icon(
                              FontAwesomeIcons.moneyBill,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),



                      /*
                      TextFormField(


                        controller: unitController,
                        style: const TextStyle(
                            color: Colors.black
                        ),

                        decoration:  InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: const BorderSide(
                              color: Colors.green, // Set the color for the border
                              width: 2.0, // Set the width of the border
                            ),
                          ),

                          labelText: 'unit',
                          labelStyle: const TextStyle(
                              color: Colors.green
                          ),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Icon(
                              FontAwesomeIcons.unity,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(
                        height: 20.0,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color:Colors.black,
                            )
                        ),
                        child: TextFormField(

                          validator: (text){
                            if(text==null || text.trim().isEmpty){
                              return 'please enter englishUnit';
                            }

                            return null;
                          },

                          controller: unitEnglishController,
                          style: const TextStyle(
                              color: Colors.black
                          ),

                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.symmetric(vertical: 20),

                            border: InputBorder.none,
                            labelText: 'EnglishUnit ( kilo,gram ,...)',
                            labelStyle: TextStyle(
                                color: Colors.grey
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Icon(
                                Icons.ac_unit_outlined,
                                color: Colors.green,
                                size: 20,
                              ),
                            ),
                          ),
                          keyboardType: TextInputType.name,
                        ),
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color:Colors.black,
                            )
                        ),
                        child: TextFormField(

                          validator: (text){
                            if(text==null || text.trim().isEmpty){
                              return 'please enter arabicCoin';
                            }

                            return null;
                          },

                          controller: arabicCoinController,
                          style: const TextStyle(
                              color: Colors.black
                          ),

                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.symmetric(vertical: 20),

                            border: InputBorder.none,
                            labelText: 'العمله ( جنيه , ريال ,...)',
                            labelStyle: TextStyle(
                                color: Colors.grey
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Icon(
                                Icons.ac_unit_outlined,
                                color: Colors.green,
                                size: 20,
                              ),
                            ),
                          ),
                          keyboardType: TextInputType.name,
                        ),
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color:Colors.black,
                            )
                        ),
                        child: TextFormField(

                          validator: (text){
                            if(text==null || text.trim().isEmpty){
                              return 'please enter englishCoin';
                            }

                            return null;
                          },

                          controller: englishCoinController,
                          style: const TextStyle(
                              color: Colors.black
                          ),

                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.symmetric(vertical: 20),

                            border: InputBorder.none,
                            labelText: 'Coin ( pound, reyal, ... )',
                            labelStyle: TextStyle(
                                color: Colors.grey
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Icon(
                                Icons.ac_unit_outlined,
                                color: Colors.green,
                                size: 20,
                              ),
                            ),
                          ),
                          keyboardType: TextInputType.name,
                        ),
                      ),
                      const SizedBox(
                        height: 10.0,
                      ),

                       */





                      Container(
                        width: double.infinity,
                        height: 40.0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            10.0,
                          ),
                          color: Colors.blue,
                        ),
                        child: MaterialButton(
                          onPressed: (){
                            updateUser();

                            //updateUser();
                          },
                          child: const Text(
                            'Update',
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              )

            ],
          ),
        ),
      ),

    );
  }









  ///*************************


  void updateUser() async {

    //step 1 >> Validator
    if (formKey.currentState?.validate()==false){
      return ;
    }

    //step 2 >> add database



    Constants.showErrorDialog(context: context, msg: 'Loading...');
    try{
      await MyDataBase.updateProductSubCat(widget.product ,countryId: widget.countryId, cityId:widget.cityId,
          catId: widget.categories.id!, 
          englishName: englishNameController.text,
          arabicName: arabicNameController.text,
        unit: unitController.text,
        arabicCoin: arabicCoinController.text, englishCoin: englishCoinController.text,
        englishUnit: unitEnglishController.text,
          description: descriptionController.text,
        price:priceController.text,
        priceDes:priceDesController.text,
        subCatId: widget.subCat.id!,
      );

      await MyDataBase.updateProductSpecialOffers(widget.product  , arabicName: arabicNameController.text,
          description: descriptionController.text,
        price: priceController.text,
        priceDes:priceDesController.text,
        englishName: englishNameController.text,
          countryId: widget.countryId, cityId:widget.cityId,
        unit: unitController.text,
        arabicCoin: arabicCoinController.text, englishCoin: englishCoinController.text,
        englishUnit: unitEnglishController.text,

      );
      await MyDataBase.updateProductPopular(widget.product , arabicName: arabicNameController.text,
        englishName: englishNameController.text,
        description: descriptionController.text, price:priceController.text,
        priceDes:priceDesController.text,
        countryId:widget.countryId,
        cityId: widget.cityId,
        unit: unitController.text,
        arabicCoin: arabicCoinController.text, englishCoin: englishCoinController.text,
        englishUnit: unitEnglishController.text,
      );

      await MyDataBase.updateProductWishlist(widget.product  , arabicName: arabicNameController.text,
          englishName: englishNameController.text,
        description: descriptionController.text, price: priceController.text,
        priceDes:priceDesController.text,
        unit: unitController.text,
        arabicCoin: arabicCoinController.text, englishCoin: englishCoinController.text,
        englishUnit: unitEnglishController.text,
      );

      await MyDataBase.updateProductAddToBag(widget.product , arabicName: arabicNameController.text,
          englishName: englishNameController.text,
        description: descriptionController.text,price: priceController.text,
        priceDes:priceDesController.text,
        unit: unitController.text,
        arabicCoin: arabicCoinController.text, englishCoin: englishCoinController.text,
        englishUnit: unitEnglishController.text,
      );

      Navigator.pop(context);
      Constants.showToast(msg: 'تم التعديل بنجاح');
    }catch(e){
      Navigator.pop(context);
      Constants.showErrorDialog(context: context, msg:' Update Profile Error');

    }

  }





}
