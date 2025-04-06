
import '../../../../core/utils/alert/firebase_constants.dart';

class SaudiArabiaCitiesModel {
  String id;
  String name;

  SaudiArabiaCitiesModel({required this.id, required this.name});

  static List<SaudiArabiaCitiesModel> getRoomCategories(){
    return [
      SaudiArabiaCitiesModel (id: FirebaseConstants.gadaId, name:'جده' ),
      SaudiArabiaCitiesModel (id: FirebaseConstants.riyadId , name:'الرياض' ),
      SaudiArabiaCitiesModel (id: FirebaseConstants.dammamId , name:'الدمام'),
      SaudiArabiaCitiesModel (id: FirebaseConstants.makaId, name:'مكه'),
      SaudiArabiaCitiesModel (id: FirebaseConstants.madinaId, name:'المدينه المنورة'),

    ];
  }


  static SaudiArabiaCitiesModel getCategoryById(String id){

    switch(id){
      case  FirebaseConstants.gadaId :{
        return
          SaudiArabiaCitiesModel (id:  FirebaseConstants.gadaId, name:'جده');
      }
      case FirebaseConstants.riyadId:{
        return
          SaudiArabiaCitiesModel (id:FirebaseConstants.riyadId, name:'الرياض' );
      }
      case FirebaseConstants.dammamId:{
        return
          SaudiArabiaCitiesModel (id: FirebaseConstants.dammamId , name:'الدمام');
      }
      case FirebaseConstants.makaId:{
        return
          SaudiArabiaCitiesModel (id: FirebaseConstants.makaId, name:'مكه');
      }
      case FirebaseConstants.madinaId:{
        return
          SaudiArabiaCitiesModel (id: FirebaseConstants.madinaId, name:'المدينه المنورة');
      }
    }
    return
      SaudiArabiaCitiesModel (id: FirebaseConstants.gadaId, name:'جده' );

  }

}

class EgyptCitiesModel {
  String id;
  String name;

  EgyptCitiesModel({required this.id, required this.name});

  static List<EgyptCitiesModel> getRoomCategories(){
    return [
      EgyptCitiesModel (id: FirebaseConstants.alexId, name:'اﻷسكندرية' ),
      EgyptCitiesModel (id: FirebaseConstants.cairoId, name:'القاهرة' ),


    ];
  }


  static EgyptCitiesModel getCategoryById(String id){

    switch(id){
      case FirebaseConstants.alexId:{
        return
          EgyptCitiesModel (id: FirebaseConstants.alexId, name:'اﻷسكندرية');
      }
      case FirebaseConstants.cairoId:{
        return
          EgyptCitiesModel (id:FirebaseConstants.cairoId, name:'القاهرة' );
      }
    }
    return
      EgyptCitiesModel (id: FirebaseConstants.alexId, name:'اﻷسكندرية' );

  }

}

class EmiratesCitiesModel {
  String id;
  String name;

  EmiratesCitiesModel({required this.id, required this.name});

  static List<EmiratesCitiesModel> getRoomCategories(){
    return [
      EmiratesCitiesModel (id: FirebaseConstants.abuZabiId, name:'ابوظبي' ),
      EmiratesCitiesModel (id: FirebaseConstants.dubaiId, name:'دبي' ),


    ];
  }
  static EmiratesCitiesModel getCategoryById(String id){

    switch(id){
      case FirebaseConstants.abuZabiId :{
        return
          EmiratesCitiesModel (id: FirebaseConstants.abuZabiId, name:'ابوظبي');
      }
      case FirebaseConstants.dubaiId:{
        return
          EmiratesCitiesModel (id:FirebaseConstants.dubaiId, name:'دبي' );
      }

    }
    return
      EmiratesCitiesModel (id: FirebaseConstants.abuZabiId, name:'ابوظبي' );

  }

}

class KuwaitCitiesModel {
  String id;
  String name;

  KuwaitCitiesModel({required this.id, required this.name});

  static List<KuwaitCitiesModel> getRoomCategories(){
    return [

      KuwaitCitiesModel (id: FirebaseConstants.kuwaitCityId, name:'الكويت'),

    ];
  }


  static KuwaitCitiesModel getCategoryById(String id){

    switch(id){

      case FirebaseConstants.kuwaitCityId:{
        return
          KuwaitCitiesModel (id: FirebaseConstants.kuwaitCityId, name:'الكويت');
      }

    }
    return
      KuwaitCitiesModel (id: FirebaseConstants.kuwaitCityId, name:'الكويت' );

  }

}

class QatarCitiesModel {
  String id;
  String name;

  QatarCitiesModel({required this.id, required this.name});

  static List<QatarCitiesModel> getRoomCategories(){
    return [

      QatarCitiesModel (id: FirebaseConstants.eldohaId, name:'الدوحه'),

    ];
  }


  static QatarCitiesModel getCategoryById(String id){

    switch(id){

      case FirebaseConstants.eldohaId:{
        return
          QatarCitiesModel (id: FirebaseConstants.eldohaId, name:'الدوحه');
      }
    }
    return
      QatarCitiesModel (id: FirebaseConstants.eldohaId, name:'الدوحه' );

  }

}