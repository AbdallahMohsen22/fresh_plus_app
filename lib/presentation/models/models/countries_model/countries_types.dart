import '../../../../core/utils/alert/firebase_constants.dart';

class CountriesTypes {
  String id;
  String name;

  CountriesTypes({required this.id, required this.name});

  static List<CountriesTypes> getRoomCategories(){
    return [
      CountriesTypes (id: FirebaseConstants.saudiArabiaID, name:'السعودية' ),
      CountriesTypes (id:FirebaseConstants.egyptId, name:'مصر' ),
      CountriesTypes (id: FirebaseConstants.emiratesId , name:'اﻷمارات'),
      CountriesTypes (id: FirebaseConstants.kuwaitId, name:'الكويت'),
      CountriesTypes (id: FirebaseConstants.qatarId, name:'قطر'),

    ];
  }


  static CountriesTypes getCategoryById(String id){

    switch(id){
      case FirebaseConstants.saudiArabiaID :{
        return
          CountriesTypes (id:FirebaseConstants.saudiArabiaID, name:'السعودية');
      }
      case FirebaseConstants.egyptId:{
        return
          CountriesTypes (id:FirebaseConstants.egyptId, name:'مصر' );
      }
      case  FirebaseConstants.emiratesId :{
        return
          CountriesTypes (id: FirebaseConstants.emiratesId, name:'اﻷمارات');
      }
      case  FirebaseConstants.kuwaitId:{
        return
          CountriesTypes (id:FirebaseConstants.kuwaitId, name:'الكويت');
      }
      case FirebaseConstants.qatarId:{
        return
          CountriesTypes (id: FirebaseConstants.qatarId, name:'قطر');
      }
    }
    return
      CountriesTypes (id:FirebaseConstants.saudiArabiaID, name:'السعودية' );

  }

}