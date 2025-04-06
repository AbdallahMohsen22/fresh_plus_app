import 'package:flutter/material.dart';
import '../../../../../../../../core/utils/icon_brocken.dart';
import '../../../../config/base/dialog_utils.dart';
import '../../../../core/utils/constants.dart';
import '../../../../database/my_database.dart';
import '../../../models/models/categories_models/categories_model.dart';
import '../../../models/models/categories_models/sub_cat_model.dart';

class AddSubCatScreen extends StatefulWidget {
  String countyId;
  String cityId;
  Categories category;
  AddSubCatScreen(
      {required this.countyId, required this.cityId, required this.category});

  @override
  State<AddSubCatScreen> createState() => _AddSubCatScreenState();
}

class _AddSubCatScreenState extends State<AddSubCatScreen> {
  var formKey = GlobalKey<FormState>();
  var arabicNameController = TextEditingController();
  var englishNameController = TextEditingController();

  var categoryController = TextEditingController();
  var descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Add Sub Category in : ${widget.category.englishName}')),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: SafeArea(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const SizedBox(
                  height: 50,
                ),

                SizedBox(
                  width: 150,
                  height: 150,
                  child: Center(
                    child: Image.asset(
                      'assets/images/orange_logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),

                Center(
                  child: Container(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 30),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 20.0,
                        ),

                        ///arabic name
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Colors.black,
                              )),
                          child: TextFormField(
                            validator: (text) {
                              if (text == null || text.trim().isEmpty) {
                                return 'please enter SubCategory Name';
                              }
                              return null;
                            },
                            controller: arabicNameController,
                            style: const TextStyle(color: Colors.black),
                            decoration: const InputDecoration(
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 20),
                              border: InputBorder.none,
                              hintText: ' Arabic Name',
                              hintStyle: TextStyle(color: Colors.black),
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
                                color: Colors.black,
                              )),
                          child: TextFormField(
                            validator: (text) {
                              if (text == null || text.trim().isEmpty) {
                                return 'please enter SubCategory Name';
                              }
                              return null;
                            },
                            controller: englishNameController,
                            style: const TextStyle(color: Colors.black),
                            decoration: const InputDecoration(
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 20),
                              border: InputBorder.none,
                              hintText: 'English Name',
                              hintStyle: TextStyle(color: Colors.black),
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
                                color: Colors.black,
                              )),
                          child: TextFormField(
                            validator: (text) {
                              if (text == null || text.trim().isEmpty) {
                                return 'please enter Description';
                              }

                              return null;
                            },
                            controller: descriptionController,
                            style: const TextStyle(color: Colors.black),
                            decoration: const InputDecoration(
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 20),
                              border: InputBorder.none,
                              hintText: 'Description',
                              hintStyle: TextStyle(color: Colors.black),
                              prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Icon(
                                  IconBroken.Paper,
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
                          height: 40.0,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              10.0,
                            ),
                            color: Colors.green,
                          ),
                          child: MaterialButton(
                            onPressed: () {
                              addSubCat(
                                  countryId: widget.countyId,
                                  cityId: widget.cityId,
                                  catId: widget.category.id!);
                            },
                            child: const Text(
                              'Create Category',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        )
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

  void addSubCat(
      {required String countryId,
      required String cityId,
      required String catId}) async {
    DialogUtils.showLoading(context, 'Loading ... ');
    try {
      var res = await MyDataBase.createSubCategory(
          SubCategories(
            arabicName: arabicNameController.text,
            description: descriptionController.text,
            englishName: englishNameController.text,
          ),
          countryId,
          cityId,
          catId);

      DialogUtils.hideLoading(context);
      Constants.showToast(msg: 'Created Successfully');
    } catch (e) {
      DialogUtils.hideLoading(context);
      Constants.showToast(msg: 'Something went wrong \n ${e.toString()}');
    }
  }
}
