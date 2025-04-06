import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

import '../../../database/my_database.dart';
import '../../widget/sliver_gridview.dart';
import '../../widget/widgets/material_widgets/navigate_widget.dart';
import 'add_adds_screen.dart';
import 'adds_widget.dart';

class ManageAddsScreen extends StatefulWidget {
  String countyId;
  String cityId;
  ManageAddsScreen({required this.countyId, required this.cityId});
  @override
  State<ManageAddsScreen> createState() => _ManageAddsScreenState();
}

class _ManageAddsScreenState extends State<ManageAddsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          navigateTo(
              context,
              AddAdds(
                countryId: widget.countyId,
                cityId: widget.cityId,
              ));
        },
          backgroundColor: Colors.green[900],
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.0))),
          label: Text(
              'اضافة اعلان',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15
            ),
          ),
        icon: Icon(
          IconlyBold.paper_plus
        ),


          ),
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: StreamBuilder(
          ///add id s
          stream:
          MyDataBase.getAdds(widget.countyId, widget.cityId),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Text(snapshot.error.toString()),
              );
            } else if (snapshot.hasData) {
              var adds =
              snapshot.data?.docs.map((doc) => doc.data()).toList();
              return GridView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                    mainAxisSpacing: 4.0,
                    crossAxisSpacing: 5,
                    height:280 ,
                    crossAxisCount: 1,
                  ),
                  itemBuilder: (_, index) {
                    //return CategorySmallItem();
                    return  AdsWidget(adds: adds[index], countyId: widget.countyId, cityId: widget.cityId);
                  },
                  //separatorBuilder: (_,index) =>SizedBox(width: 5.0,),
                  itemCount: adds!.length);
            } else {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
          },
        ),
      ),
    );
  }
}
