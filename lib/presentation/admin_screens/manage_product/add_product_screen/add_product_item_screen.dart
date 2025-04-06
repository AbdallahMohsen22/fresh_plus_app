import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:new_fresh_plus/core/utils/date_utils.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../config/base/dialog_utils.dart';
import '../../../../core/utils/constants.dart';
import '../../../../database/my_database.dart';
import '../../../models/models/categories_models/categories_model.dart';
import '../../../models/models/products_models/product_model.dart';
import '../../../widget/widgets/material_widgets/button_widget.dart';





class AddProductsScreen extends StatefulWidget {
  String countryId;
  String cityId;
  Categories category;
  AddProductsScreen({
    required this.category , required this.countryId,required this.cityId  });

  @override
  State<AddProductsScreen> createState() => _AddProductsScreenState();
}

class _AddProductsScreenState extends State<AddProductsScreen> {
  var formKey=GlobalKey<FormState>();
  var arabicNameController =TextEditingController();
  var englishNameController =TextEditingController();

  var categoryController =TextEditingController();
  var descriptionController =TextEditingController();
  var priceController =TextEditingController();
  var priceDesController =TextEditingController();
  var quantityController =TextEditingController();
  var unitController =TextEditingController();

  var unitEnglishController =TextEditingController();
  var arabicCoinController =TextEditingController();
  var englishCoinController =TextEditingController();


  ///arabic unit
  String arabicUnitDownValue = 'كيلوجرام';
  var arabicItems = [
    'كيلوجرام',
    'جرام',
    'حزمة',
    'صندوق',
    'كرتون',
    'علبه',
    'حبه',
    'كيس',
  ];
  ///english unit
  String englishUnitDownValue = 'kilogram';
  var englishItems = [
    'kilogram',
    'gram',
    'package ',
    'box',
    'can',
    'carton',
    'grain',
    'bag',
  ];
  ///arabic coin
  String arabicCoinDownValue = 'ر.س';
  var arabicCoinList = [
    'ر.س',
    'ج.م',
    'د.ا',
    'د.ك',
    'ر.ق',

  ];
  ///english coin
  String englishCoinDownValue = "SAR";
  var englishCoinList = [
    'SAR',
    'EGP',
    'AED ',
    'KWD',
    'QAR',
  ];




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.category.arabicName}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: SafeArea(
          child: Form(
            key: formKey,
            child: Column(
              children: [


                Center(
                  child: Container(
                    padding: const EdgeInsets.only(left: 20,right: 20 ,top: 30 ),
                    child: Column(
                      children: [

                        const SizedBox(
                          height: 20.0,
                        ),
                        ///name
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
                                return 'please enter Product Name';
                              }
                              return null;
                            },

                            controller: arabicNameController,
                            style: const TextStyle(
                                color: Colors.black
                            ),

                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 20),

                              border: InputBorder.none,
                              hintText: 'الاسم بالعربي',
                              hintStyle: TextStyle(
                                  color: Colors.grey
                              ),
                              prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Icon(
                                  Icons.wallet_outlined,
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
                                return 'please enter Product Name';
                              }
                              return null;
                            },

                            controller: englishNameController,
                            style: const TextStyle(
                                color: Colors.black
                            ),

                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 20),

                              border: InputBorder.none,
                              hintText: 'English Name',
                              hintStyle: TextStyle(
                                  color: Colors.grey
                              ),
                              prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Icon(
                                  Icons.wallet_outlined,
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
                        /// desc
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
                                return 'please enter Description';
                              }

                              return null;
                            },

                            controller: descriptionController,
                            style: const TextStyle(
                                color: Colors.black
                            ),

                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 20),

                              border: InputBorder.none,
                              hintText: 'الوصف',
                              hintStyle: TextStyle(
                                  color: Colors.grey
                              ),
                              prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Icon(
                                  IconlyBroken.paper,
                                  color: Colors.green,
                                  size: 20,
                                ),
                              ),
                            ),
                            keyboardType: TextInputType.emailAddress,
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
                                return 'please enter Description';
                              }

                              return null;
                            },

                            controller: priceController,
                            style: const TextStyle(
                                color: Colors.black
                            ),

                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 20),

                              border: InputBorder.none,
                              hintText: 'السعر',
                              hintStyle: TextStyle(
                                  color: Colors.grey
                              ),
                              prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Icon(
                                  Icons.money_outlined,
                                  color: Colors.green,
                                  size: 20,
                                ),
                              ),
                            ),
                            keyboardType: TextInputType.number,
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

                            /*
                                  validator: (text){

                                    if(text==null || text.trim().isEmpty){
                                      return 'please enter Price descound';
                                    }

                                    return null;
                                  },

                                   */

                            controller: priceDesController,
                            style: const TextStyle(
                                color: Colors.black
                            ),

                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 20),

                              border: InputBorder.none,
                              hintText: 'السعر بعد الخصم',
                              hintStyle: TextStyle(
                                  color: Colors.grey
                              ),
                              prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Icon(
                                  Icons.money_outlined,
                                  color: Colors.green,
                                  size: 20,
                                ),
                              ),
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                         const SizedBox(
                          height: 20.0,
                        ),
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Colors.black,
                              )),
                          child: TextFormField(
                            /*
                                  validator: (text){

                                    if(text==null || text.trim().isEmpty){
                                      return 'please enter Price descound';
                                    }

                                    return null;
                                  },

                                   */

                            controller: quantityController,
                            style: const TextStyle(color: Colors.black),
                            decoration: const InputDecoration(
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 20),
                              border: InputBorder.none,
                              hintText: 'الكميه',
                              hintStyle: TextStyle(color: Colors.grey),
                              prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Icon(
                                  Icons.numbers,
                                  color: Colors.green,
                                  size: 20,
                                ),
                              ),
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),



                        const SizedBox(
                          height: 20.0,
                        ),

                        /*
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
                                return 'please enter Unit';
                              }

                              return null;
                            },

                            controller: unitController,
                            style: const TextStyle(
                                color: Colors.black
                            ),

                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 20),

                              border: InputBorder.none,
                              hintText: 'الوحده ( كيلو او جرام او...)',
                              hintStyle: TextStyle(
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
                              hintText: 'EnglishUnit ( kilo,gram ,...)',
                              hintStyle: TextStyle(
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

                         */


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
                                  IconlyBroken.category,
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
                                arabicUnitDownValue = newValue!;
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
                                  IconlyBroken.category,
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
                                  IconlyBroken.category,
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
                                  IconlyBroken.category,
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
                              });
                            },
                          ),
                        ),

                        const SizedBox(
                          height: 20.0,
                        ),

                        /*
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
                              hintText: 'العمله ( جنيه , ريال ,...)',
                              hintStyle: TextStyle(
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
                              hintText: 'Coin ( pound, reyal, ... )',
                              hintStyle: TextStyle(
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
                        Row(
                          children: [

                            Expanded(
                              child: ButtonWidget(
                                  icon: FontAwesomeIcons.photoFilm,
                                  text: 'Gallery',
                                  onClicked: getGalleryProductImage),
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Expanded(
                              child: ButtonWidget(
                                  icon: FontAwesomeIcons.camera,
                                  text: 'Camera',
                                  onClicked: getCameraProductImage),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 10.0,
                        ),

                        ///image

            productImageFile != null
                ? Stack(
              alignment: AlignmentDirectional.topEnd,
              children: [
                Container(
                  width: double.infinity,
                  height: 300,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                    image: DecorationImage(
                        image: FileImage(productImageFile!), fit: BoxFit.cover),
                  ),
                ),
                IconButton(
                    onPressed: () {
                      setState(() {
                        removePostImage();
                      });
                    },
                    icon: const CircleAvatar(
                      radius: 20.0,
                      child: Icon(
                        Icons.close,
                        size: 16.0,
                      ),
                    )),
              ],
            )
                : const SizedBox(
              height: 5.0,
            ),
                        const SizedBox(
                          height: 5.0,
                        ),
                        Container(
                          height: 40.0,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              10.0,
                            ),
                            color: Colors.green,

                          ),




                          child: MaterialButton(
                            onPressed: (){
                              DialogUtils.showMessage(context, 'هل انت متاكد من اضافه هذا المنتج الجديد؟',
                                  posActionTitle: 'نعم',
                                  posAction: (){
                                    productImageFile!=null ? uploadProductImage() :DialogUtils.showMessage(context, 'من فضلك اختر صوره المنتج',
                                        posActionTitle: 'ok',
                                        posAction: (){
                                        }
                                    ) ;
                                  },
                                  negAction: (){},
                                  negActionTitle: 'لا'
                              ) ;

                            },
                            child: const Text(
                              'Add New Product',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 40,
                        ),



                      ],
                    ),
                  ),
                ),
                /// big column


              ],
            ),
          ),

        ),
      ),
    );
  }
  void addProduct() async {
    DialogUtils.showLoading(context, 'انتظر من فضلك ...');
    try {
      /*
      addProduct(widget.category.id!, titleController.text, descriptionController.text, selectedProductCategory.id,selectedProductCategory.imageUrl ,
          priceController.text,priceDesController.text,unitController.text,countryId: widget.countryId, cityId:widget.cityId, categoryId: widget.category.id!);
    }
       */
      var res = await MyDataBase.insertProduct(
          widget.countryId,
          widget.cityId,
          widget.category.id!,
          ProductModel(
            arabicName: arabicNameController.text,
            englishName: englishNameController.text,
            catId: arabicNameController.text,
            description: descriptionController.text,
            imageUrl: '',
            price:priceController.text,
            priceDes: priceDesController.text,
            quantity: double.parse(quantityController.text).toDouble(),
            size:"1",
            dateTime: DateTime.now().extractDateOnly(),
            unit: arabicUnitDownValue,
            categoryId: widget.category.id!, subCategoryId: '',
            englishUnit: englishUnitDownValue,
            englishCoin: englishCoinDownValue,
            arabicCoin: arabicCoinDownValue,

            //userName: SharedData.user!.fullName, dateTime:DateTime.now().subtract(const Duration(days: 365)), address: '', phone: SharedData.user!.phoneNumber,

          )
      );

      DialogUtils.hideLoading(context);
      DialogUtils.showLoading(context, 'تمت اﻷضافة بنجاح',
      );
    } catch (e) {
      DialogUtils.hideLoading(context);
      DialogUtils.showLoading(context,'Something went wrong ${e.toString()}');
    }
  }


  final ImagePicker picker = ImagePicker();
  String productImageUrl = '';
  XFile? productImage;
  File? productImageFile;
  Future<void> getGalleryProductImage() async {
    productImage = await picker.pickImage(
      source:ImageSource.gallery,
    );
    if (productImage != null) {
      setState(() {
        productImageFile = File(productImage!.path);
      });
    } else {}
  }
  Future<void> getCameraProductImage()async{
    productImage = await picker.pickImage(
      source: ImageSource.camera,
    );
    if (productImage != null) {
      setState(() {
        productImageFile = File(productImage!.path);
      });
    } else {
    }
  }
  void removePostImage(){
    setState(() {
      productImageFile=null;
    });
  }
  void uploadProductImage() async {
    final firebaseStorage = FirebaseStorage.instance;
    //var firebase_storage;
    if (!kIsWeb && Platform.isAndroid){
      await firebaseStorage
          .ref()
          .child('posts/${Uri.file(productImage!.path).pathSegments.last}')
          .putFile(productImageFile!)
          .then((value) {
        value.ref.getDownloadURL().then((value) async {
          productImageUrl = value;
          //step 1 >> Validator
          if (formKey.currentState?.validate()==false){
            return ;
          }


          //step 2 >> add database
          ProductModel productModel=ProductModel(
            arabicName: arabicNameController.text,
            englishName: englishNameController.text,
            catId: arabicNameController.text,
            description: descriptionController.text,
            imageUrl: productImageUrl,
            price:priceController.text,
            priceDes: priceDesController.text,
            quantity: double.parse(quantityController.text).toDouble(),
            size:"1",
            dateTime: DateTime.now().extractDateOnly(),
            unit: arabicUnitDownValue,
            categoryId: widget.category.id!, subCategoryId: '',
            englishUnit: englishUnitDownValue,
            englishCoin: englishCoinDownValue,
            arabicCoin: arabicCoinDownValue,

            //userName: SharedData.user!.fullName, dateTime:DateTime.now().subtract(const Duration(days: 365)), address: '', phone: SharedData.user!.phoneNumber,

          );

          await MyDataBase.insertProduct(widget.countryId,
              widget.cityId,
              widget.category.id!,
              productModel);
          Constants.showErrorDialog(context: context, msg: 'تمت الاضافه بنجاح');

          //Constants.showToast(msg: 'تمت الاضافه بنجاح');

          // emit(SocialUploadProfileImageSuccessState());
        }).catchError((error) {
          print(error.toString());
        });
      }).catchError((error) {
        print(error.toString());
      });
    }


  }


}

