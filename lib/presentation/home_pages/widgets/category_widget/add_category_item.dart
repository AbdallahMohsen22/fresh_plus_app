import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../config/base/base.dart';
import '../../../../core/utils/icon_brocken.dart';
import '../../../models/models/categories_models/type_categories_model.dart';
import 'category_viewmodel.dart';

class AddCategoryScreen extends StatefulWidget {
  final String countyId;
  final String cityId;
  AddCategoryScreen({required this.countyId, required this.cityId});
  @override
  State<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState
    extends BaseState<AddCategoryScreen, AddCategoryViewModel>
    implements AddCategoryNavigator {
  var formKey = GlobalKey<FormState>();
  var arabicNameController = TextEditingController();
  var englishNameController = TextEditingController();
  var categoryController = TextEditingController();
  var descriptionController = TextEditingController();
  @override
  AddCategoryViewModel initViewModel() {
    return AddCategoryViewModel();
  }

  ///cat
  List<ProductCategoriesType> allCat =
      ProductCategoriesType.getRoomCategories();
  late ProductCategoriesType selectedCategory;

  @override
  void initState() {
    super.initState();
    selectedCategory = allCat[0];
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => viewModel,
      child: Stack(
        children: [
          Scaffold(
            appBar: AppBar(),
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
                          padding: const EdgeInsets.only(
                              left: 20, right: 20, top: 30),
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 20.0,
                              ),

                              ///Arabic Name
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: Colors.black,
                                    )),
                                child: TextFormField(
                                  validator: (text) {
                                    if (text == null || text.trim().isEmpty) {
                                      return 'please enter Category Arabic Name';
                                    }
                                    return null;
                                  },
                                  controller: arabicNameController,
                                  style: const TextStyle(color: Colors.black),
                                  decoration: const InputDecoration(
                                    contentPadding:
                                        EdgeInsets.symmetric(vertical: 20),
                                    border: InputBorder.none,
                                    hintText: 'Category Arabic Name',
                                    hintStyle: TextStyle(color: Colors.black),
                                    prefixIcon: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 20),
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

                              ///categories drop down button
                              /**
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color:Colors.black,
                                    )
                                ),
                                child: DropdownButtonFormField <ProductCategoriesType>(
                                    style: const TextStyle(
                                        color: Colors.white
                                    ),
                                    decoration: const InputDecoration(

                                      contentPadding: EdgeInsets.symmetric(vertical: 20),

                                      border: InputBorder.none,
                                      hintText: 'Product Category',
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
                                    value: selectedCategory,

                                    items: allCat.map((cat){
                                      return DropdownMenuItem <ProductCategoriesType>(
                                          value: cat,
                                          child: Row(
                                            children: [

                                              Text(cat.name,
                                                style: const TextStyle(
                                                    fontSize: 17.0,
                                                    color: Colors.black
                                                ),),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              Image.asset(
                                                'assets/images/categories_images/${cat.imageName}',
                                                width: 40,
                                                height: 40,
                                              ) ,


                                            ],
                                          )
                                      );
                                    }).toList(),
                                    onChanged: (item){
                                      if(item ==null )return;
                                      setState(() {
                                        selectedCategory=item;
                                      });

                                    }),
                              ),
                                  **/

                              ///english name
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: Colors.black,
                                    )),
                                child: TextFormField(
                                  validator: (text) {
                                    if (text == null || text.trim().isEmpty) {
                                      return 'please enter Category Arabic Name';
                                    }
                                    return null;
                                  },
                                  controller: englishNameController,
                                  style: const TextStyle(color: Colors.black),
                                  decoration: const InputDecoration(
                                    contentPadding:
                                        EdgeInsets.symmetric(vertical: 20),
                                    border: InputBorder.none,
                                    hintText: 'Category English Name',
                                    hintStyle: TextStyle(color: Colors.black),
                                    prefixIcon: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 20),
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
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 20),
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
                                    submit();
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
          ),
        ],
      ),
    );
  }

  void submit() {
    if (formKey.currentState?.validate() == false) {
      return;
    }
    viewModel.addRoom(
        arabicName: arabicNameController.text,
        englishName: englishNameController.text,
        description: descriptionController.text,
        catId: '',
        countryId: widget.countyId,
        cityId: widget.cityId);
  }

  @override
  void gotoHome() {
    // TODO: implement gotoHome
    Navigator.pop(context);
  }
}

class CustomContainerShapeBorder extends CustomPainter {
  final double height;
  final double width;
  final Color fillColor;
  final double radius;

  CustomContainerShapeBorder({
    this.height = 400.0,
    this.width = 300.0,
    this.fillColor = Colors.white12,
    this.radius = 50.0,
  });
  @override
  void paint(Canvas canvas, Size size) {
    Path path = new Path();
    path.moveTo(0.0, -radius);
    path.lineTo(0.0, -(height - radius));
    path.conicTo(0.0, -height, radius, -height, 1);
    path.lineTo(width - radius, -height);
    path.conicTo(width, -height, width, -(height + radius), 1);
    path.lineTo(width, -(height - radius));
    path.lineTo(width, -radius);

    path.conicTo(width, 0.0, width - radius, 0.0, 1);
    path.lineTo(radius, 0.0);
    path.conicTo(0.0, 0.0, 0.0, -radius, 1);
    path.close();
    canvas.drawPath(path, Paint()..color = fillColor);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
