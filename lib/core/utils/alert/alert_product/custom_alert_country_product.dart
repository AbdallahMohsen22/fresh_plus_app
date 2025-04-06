import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/core/utils/alert/alert_product/custom_alert_city_product.dart';

import '../../../../presentation/models/models/countries_model/countries_types.dart';

class CustomAlertCountriesProductDialog extends StatefulWidget {



  @override
  _CustomAlertCountriesProductDialogState createState() => _CustomAlertCountriesProductDialogState();
}

class _CustomAlertCountriesProductDialogState extends State<CustomAlertCountriesProductDialog> {
  int selectedIndex = 0; // Default selected index


  ///country
  List <CountriesTypes> allCountriesCat =CountriesTypes.getRoomCategories();
  late CountriesTypes selectedCountryCategory ;

  @override
  void initState() {

    super.initState();
    selectedCountryCategory=allCountriesCat[0];
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(

      title: const Text('الدولة'),
      content: Column(
        children: [
          const Text(':من فضلك قم ياختيار الدوله'),
          const SizedBox(height: 8),
          _buildCupertinoPicker(),
        ],
      ),
      actions: [
        CupertinoDialogAction(
          child: const Text(
            "cancel",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold
            ),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        CupertinoDialogAction(
          child: const Text(
            "ok",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold
            ),
          ),
          onPressed: () {
            // Handle OK button press with the selected option

            Navigator.of(context).pop();
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return CustomAlertCitiesProductDialog(countryName: selectedCountryCategory.name,);
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildCupertinoPicker() {
    return SizedBox(
      height: 200,
      child: CupertinoPicker(
        itemExtent: 40,
        onSelectedItemChanged: (int index) {
          setState(() {
            selectedCountryCategory = allCountriesCat[index];
            print(selectedCountryCategory.id);
          });
        },
        children: allCountriesCat.map((CountriesTypes country) {

          return Center(
            child: Text(country.name), // Replace 'name' with the property representing the option
          );
        }).toList(),
      ),
    );
  }


}



