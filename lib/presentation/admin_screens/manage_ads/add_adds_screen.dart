import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../../../config/base/dialog_utils.dart';
import '../../../core/utils/constants.dart';
import '../../../database/my_database.dart';
import '../../models/models/adds_model.dart';
import '../../widget/widgets/material_widgets/button_widget.dart';






class AddAdds extends StatefulWidget {
  String countryId;
  String cityId;
  AddAdds({
    required this.countryId,required this.cityId
  });

  @override
  State<AddAdds> createState() => _AddAddsState();
}

class _AddAddsState extends State<AddAdds> {
  var formKey=GlobalKey<FormState>();
  var arabicNameController =TextEditingController();







  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'اضافة اعلان',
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
                                return 'please enter Adds Name';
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
                              DialogUtils.showMessage(context, 'هل انت متاكد من اضافه هذا الاعلان الجديد؟',
                                  posActionTitle: 'نعم',
                                  posAction: (){
                                    productImageFile!=null ? uploadProductImage() :DialogUtils.showMessage(context, 'من فضلك اختر صوره الأعلان',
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
                              'اضافه الاعلان',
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
          .child('adds/${Uri.file(productImage!.path).pathSegments.last}')
          .putFile(productImageFile!)
          .then((value) {
        value.ref.getDownloadURL().then((value) async {
          productImageUrl = value;
          //step 1 >> Validator
          if (formKey.currentState?.validate()==false){
            return ;
          }


          //step 2 >> add database
          AddsModel addsModel=AddsModel(
            arabicName: arabicNameController.text,
            imageUrl: productImageUrl,  //userName: SharedData.user!.fullName, dateTime:DateTime.now().subtract(const Duration(days: 365)), address: '', phone: SharedData.user!.phoneNumber,
          );

          await MyDataBase.createAdds(
            addsModel,
            widget.countryId,
            widget.cityId,
          );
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

