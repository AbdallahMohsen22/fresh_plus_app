import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../presentation/models/models/countries_model/countries_types.dart';
import 'city_alert_for_adds.dart';
// For Material-style dropdown button (optional)
class CustomAlertCountriesDialogForAdds extends StatefulWidget {



  @override
  _CustomAlertCountriesDialogForAddsState createState() => _CustomAlertCountriesDialogForAddsState();
}

class _CustomAlertCountriesDialogForAddsState extends State<CustomAlertCountriesDialogForAdds> {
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

      title: Text('الدولة'),
      content: Column(
        children: [
          Text(':من فضلك قم ياختيار الدوله'),
          SizedBox(height: 8),
          _buildCupertinoPicker(),
        ],
      ),
      actions: [
        CupertinoDialogAction(
          child: Text(
            "cancel",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold
            ),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        CupertinoDialogAction(
          child: Text(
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
                return CustomAlertCitiesDialogForAdds(countryName: selectedCountryCategory.name,);
              },
            );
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



