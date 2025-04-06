import 'package:flutter/material.dart';
import '../../../../../../../core/utils/date_utils.dart';
import '../../../widget/widgets/material_widgets/navigate_widget.dart';
import 'get_filterd_data.dart';

class DateFilterData extends StatefulWidget {
  final String countryId;
  final String cityId;
  DateFilterData({required this.countryId,required this.cityId});
  @override
  State<DateFilterData> createState() => _DateFilterDataState();
}

class _DateFilterDataState extends State<DateFilterData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(children: [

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

              ///first date
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(

                    'First Day',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.green,
                        fontSize: 17.0
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: (){
                      showTaskDatePicker();
                    },
                    child: Text(
                      MyDateUtils.formatTaskDate(selectedFirstDate),
                      style: TextStyle(
                          fontSize: 18.0,
                          color: Theme.of(context).primaryColor
                      ),),
                  ),
                ],
              ),
              const SizedBox(
                height: 20.0,
              ),
              ///second day
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(

                    'Second Day',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.green,
                        fontSize: 17.0
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: (){
                      showTaskSecondDatePicker();
                    },
                    child: Text(
                      MyDateUtils.formatTaskDate(selectedSecondDate),
                      style: TextStyle(
                          fontSize: 18.0,
                          color: Theme.of(context).primaryColor
                      ),),
                  ),
                ],
              ),

              const SizedBox(
                height: 20.0,
              ),

              SizedBox(
                width: double.infinity,
                height: 45.0,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      // primary: Colors.green,
                    ),
                    onPressed: (){

                      navigateTo(context, GetFilterData(
                          countryId: widget.countryId,
                          cityId: widget.cityId,
                          selectedFirstDate: selectedFirstDate,
                          selectedSecondDate: selectedSecondDate));
                    }, child:  const Text(
                    'بحث'
                )),
              )
            ],),
          ),
        ),
      ),
    );
  }

  DateTime selectedFirstDate=DateTime.now();
  void showTaskDatePicker() async{
    var userSelectedDate= await showDatePicker(
        context: context,
        initialDate: selectedFirstDate,
        firstDate: DateTime.now().subtract(const Duration(days: 365)),
        lastDate:DateTime.now().add(const Duration(days: 365)));

    if(userSelectedDate==null){
      return;
    }
    setState(() {
      selectedFirstDate =userSelectedDate;

    });
  }

  DateTime selectedSecondDate=DateTime.now();
  void showTaskSecondDatePicker() async{
    var userSelectedDate= await showDatePicker(
        context: context,
        initialDate: selectedSecondDate,
        firstDate: DateTime.now().subtract(const Duration(days: 365)),
        lastDate:DateTime.now().add(const Duration(days: 365)));

    if(userSelectedDate==null){
      return;
    }
    setState(() {
      selectedSecondDate =userSelectedDate;

    });
  }
}
