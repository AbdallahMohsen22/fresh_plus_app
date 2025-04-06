
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../database/my_database.dart';
import '../../../../presentation/admin_screens/oreder_admin/orders_admin.dart';
import '../../../../presentation/models/models/cities_models/cities_model.dart';
import '../../../../presentation/models/models/cities_models/cities_type.dart';
import '../../../../presentation/widget/widgets/material_widgets/navigate_widget.dart';
import '../../constants.dart';
import '../firebase_constants.dart';
class CustomAlertAdminOrderCitiesDialog extends StatefulWidget {
  String countryName;
  CustomAlertAdminOrderCitiesDialog({required this.countryName});
  @override
  _CustomAlertAdminOrderCitiesDialogState createState() =>
      _CustomAlertAdminOrderCitiesDialogState();
}

class _CustomAlertAdminOrderCitiesDialogState
    extends State<CustomAlertAdminOrderCitiesDialog> {
  int selectedIndex = 0; // Default selected index

  List<String> options = ['Option 1', 'Option 2', 'Option 3', 'Option 4'];

  ///cities
  List<SaudiArabiaCitiesModel> allSaudiCitiesCat =
      SaudiArabiaCitiesModel.getRoomCategories();
  late SaudiArabiaCitiesModel selectedSaudiCitiesCategory;

  List<EgyptCitiesModel> allEgyptCitiesCat =
      EgyptCitiesModel.getRoomCategories();
  late EgyptCitiesModel selectedEgyptCitiesCategory;

  List<EmiratesCitiesModel> allEmiratesCitiesCat =
      EmiratesCitiesModel.getRoomCategories();
  late EmiratesCitiesModel selectedEmiratesCitiesCategory;

  List<KuwaitCitiesModel> allKuwaitCitiesCat =
      KuwaitCitiesModel.getRoomCategories();
  late KuwaitCitiesModel selectedKuwaitCitiesCategory;

  List<QatarCitiesModel> allQatarCitiesCat =
      QatarCitiesModel.getRoomCategories();
  late QatarCitiesModel selectedQatarCitiesCategory;

  @override
  void initState() {
    super.initState();
    selectedSaudiCitiesCategory = allSaudiCitiesCat[0];
    selectedEgyptCitiesCategory = allEgyptCitiesCat[0];
    selectedEmiratesCitiesCategory = allEmiratesCitiesCat[0];
    selectedKuwaitCitiesCategory = allKuwaitCitiesCat[0];
    selectedQatarCitiesCategory = allQatarCitiesCat[0];
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text(widget.countryName),
      content: Column(
        children: [
          const Text(':من فضلك قم ياختيار المدينه'),
          const SizedBox(height: 8),
          _buildCupertinoPicker(),
        ],
      ),
      actions: [
        CupertinoDialogAction(
          child: Text(
            "cancel",
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        CupertinoDialogAction(
          child: Text(
            "ok",
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold),
          ),
          onPressed: () {
            Navigator.of(context).pop();

            navigateTo(
                context,
                ShowAdminOrder(
                  cityId: widget.countryName == 'السعودية'
                      ? selectedSaudiCitiesCategory.id
                      : widget.countryName == 'مصر'
                          ? selectedEgyptCitiesCategory.id
                          : widget.countryName == 'اﻷمارات'
                              ? selectedEmiratesCitiesCategory.id
                              : widget.countryName == 'الكويت'
                                  ? selectedKuwaitCitiesCategory.id
                                  : selectedQatarCitiesCategory.id,
                  countryId: widget.countryName == 'السعودية'
                      ? FirebaseConstants.saudiArabiaID
                      : widget.countryName == 'مصر'
                          ? FirebaseConstants.egyptId
                          : widget.countryName == 'اﻷمارات'
                              ? FirebaseConstants.emiratesId
                              : widget.countryName == 'الكويت'
                                  ? FirebaseConstants.kuwaitId
                                  : FirebaseConstants.qatarId,
                ));

            /*
            navigateTo(context, AddCategoryScreen(
              countyId: widget.countryName=='السعودية'?FirebaseConstants.saudiArabiaID
                  : widget.countryName=='مصر'?FirebaseConstants.egyptId
                  : widget.countryName=='اﻷمارات'?FirebaseConstants.emiratesId
                  : widget.countryName=='الكويت'?FirebaseConstants.kuwaitId
                  : FirebaseConstants.qatarId,
              cityId: widget.countryName=='السعودية'?selectedSaudiCitiesCategory.id
                  : widget.countryName=='مصر'?selectedEgyptCitiesCategory.id
                  : widget.countryName=='اﻷمارات'?selectedEmiratesCitiesCategory.id
                  : widget.countryName=='الكويت'?selectedKuwaitCitiesCategory.id
                  : selectedQatarCitiesCategory.id,

            ));

             */
            // Handle OK button press with the selected option
            //addCity();
          },
        ),
      ],
    );
  }

  Widget _buildCupertinoPicker() {
    return Container(
      height: 200,
      child: CupertinoPicker(
        itemExtent: 40,
        onSelectedItemChanged: (int index) {
          setState(() {
            if (widget.countryName == 'السعودية') {
              selectedSaudiCitiesCategory = allSaudiCitiesCat[index];
            }
            if (widget.countryName == "مصر") {
              selectedEgyptCitiesCategory = allEgyptCitiesCat[index];
            }
            if (widget.countryName == 'اﻷمارات') {
              selectedEmiratesCitiesCategory = allEmiratesCitiesCat[index];
            }
            if (widget.countryName == 'الكويت') {
              selectedKuwaitCitiesCategory = allKuwaitCitiesCat[index];
            }
            if (widget.countryName == 'قطر') {
              selectedKuwaitCitiesCategory = allKuwaitCitiesCat[index];
            }
          });
        },
        children: widget.countryName == 'السعودية'
            ? allSaudiCitiesCat.map((SaudiArabiaCitiesModel country) {
                return Center(
                  child: Text(country
                      .name), // Replace 'name' with the property representing the option
                );
              }).toList()
            : widget.countryName == 'مصر'
                ? allEgyptCitiesCat.map((EgyptCitiesModel country) {
                    return Center(
                      child: Text(country
                          .name), // Replace 'name' with the property representing the option
                    );
                  }).toList()
                : widget.countryName == 'اﻷمارات'
                    ? allEmiratesCitiesCat.map((EmiratesCitiesModel country) {
                        return Center(
                          child: Text(country
                              .name), // Replace 'name' with the property representing the option
                        );
                      }).toList()
                    : widget.countryName == 'الكويت'
                        ? allKuwaitCitiesCat.map((KuwaitCitiesModel country) {
                            return Center(
                              child: Text(country
                                  .name), // Replace 'name' with the property representing the option
                            );
                          }).toList()
                        : allQatarCitiesCat.map((QatarCitiesModel country) {
                            return Center(
                              child: Text(country
                                  .name), // Replace 'name' with the property representing the option
                            );
                          }).toList(),
      ),
    );
  }

  void addCity() async {
    try {
      var res = await MyDataBase.createCity(
          CitiesModel(
              name: widget.countryName == 'السعودية'
                  ? selectedSaudiCitiesCategory.name
                  : widget.countryName == 'مصر'
                      ? selectedEgyptCitiesCategory.name
                      : widget.countryName == 'اﻷمارات'
                          ? selectedEmiratesCitiesCategory.name
                          : widget.countryName == 'الكويت'
                              ? selectedKuwaitCitiesCategory.name
                              : selectedQatarCitiesCategory.name),
          widget.countryName == 'السعودية'
              ? FirebaseConstants.saudiArabiaID
              : widget.countryName == 'مصر'
                  ? FirebaseConstants.egyptId
                  : widget.countryName == 'اﻷمارات'
                      ? FirebaseConstants.emiratesId
                      : widget.countryName == 'الكويت'
                          ? FirebaseConstants.kuwaitId
                          : FirebaseConstants.qatarId);

      Constants.showErrorDialog(context: context, msg: 'Creating Successfully');
    } catch (e) {
      Constants.showErrorDialog(context: context, msg: 'Error');
    }
  }
}
