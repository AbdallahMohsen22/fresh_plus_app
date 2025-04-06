class SpicesTypes {
  String id;
  String name;
  String imageUrl;

  SpicesTypes({required this.id, required this.name, required this.imageUrl,});

  static List<SpicesTypes> getRoomCategories(){
    return [


      SpicesTypes (id: 'Ajwain', name:'Ajwain',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FAjwain.png?alt=media&token=28d84ecc-afd8-4472-875c-186f3066b261'
      ),

      SpicesTypes (id: 'BayLeaves', name:'BayLeaves',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FBayLeaves.png?alt=media&token=599986ef-412f-4629-8534-1fe478aad07d'
      ),

      SpicesTypes (id: 'BlackPepper', name:'BlackPepper',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FBlackPepper.png?alt=media&token=6a4d0982-e04e-4183-9bde-bd2474d2ab77'
      ),

      SpicesTypes (id: 'ChiliPowder', name:'ChiliPowder',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FChiliPowder.png?alt=media&token=3fc7d5fd-01ca-4abd-beb7-561a6888b5bc'
      ),

      SpicesTypes (id: 'Cloves', name:'Cloves',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FCloves.png?alt=media&token=529a154d-6e17-473e-8db5-01a4da7746ea'
      ),

      SpicesTypes (id: 'Coriander', name:'Coriander',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FCoriander.png?alt=media&token=98176571-6c9c-4890-a665-142341f8e642'
      ),

      SpicesTypes (id: 'Cumin', name:'Cumin',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FCumin.png?alt=media&token=735e415a-c2dc-49f8-a38f-bf49c2048baf'
      ),

      SpicesTypes (id: 'CurryPowder', name:'CurryPowder',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FCurryPowder.png?alt=media&token=04602526-830a-409c-9543-ff1f4320c1c2'
      ),

      SpicesTypes (id: 'Fenugreek', name:'Fenugreek',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FFenugreek.png?alt=media&token=f8977b6e-5114-4f83-b527-99d2f6ccb8c7'
      ),

      SpicesTypes (id: 'MustardSeeds', name:'MustardSeeds',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FMustardSeeds.png?alt=media&token=69ffe2dc-f6ed-437e-9a8e-eb36e07fbec2'
      ),

      SpicesTypes (id: 'Nutmeg', name:'Nutmeg',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FNutmeg.png?alt=media&token=732cf808-b6d8-4212-a07d-43ca29ef0e7d'
      ),

      SpicesTypes (id: 'Paprika', name:'Paprika',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FPaprika.png?alt=media&token=7b37640a-906e-4092-90e9-d5dca234646e'
      ),

      SpicesTypes (id: 'Saffron', name:'Saffron',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FSaffron.png?alt=media&token=dcca2099-34c6-4c49-b722-49c919328db8'
      ),

      SpicesTypes (id: 'Turmeric', name:'Turmeric',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FTurmeric.png?alt=media&token=35c8640b-f80e-46f9-b8ff-308bf2bb26a6'
      ),

      SpicesTypes (id: 'cinnamon', name:'cinnamon',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2Fcinnamon.png?alt=media&token=65221925-c205-4216-9afa-e4ef5dcbd67c'
      ),

      SpicesTypes (id: 'pepperPowder', name:'pepperPowder',imageUrl:
      'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FpepperPowder.png?alt=media&token=93aa2a2d-f759-4215-822a-9c6f3b90522b'
      ),




    ];
  }


  static SpicesTypes getCategoryById(String id){

    switch(id){
      case 'Ajwain' :{
        return       SpicesTypes (id: 'Ajwain', name:'Ajwain',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FAjwain.png?alt=media&token=28d84ecc-afd8-4472-875c-186f3066b261'
    );


    }

      case 'BayLeaves' :{
        return      SpicesTypes (id: 'BayLeaves', name:'BayLeaves',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FBayLeaves.png?alt=media&token=599986ef-412f-4629-8534-1fe478aad07d'
    );


    }

      case 'BlackPepper' :{
        return      SpicesTypes (id: 'BlackPepper', name:'BlackPepper',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FBlackPepper.png?alt=media&token=6a4d0982-e04e-4183-9bde-bd2474d2ab77'
    );


    }

      case 'ChiliPowder' :{
        return      SpicesTypes (id: 'ChiliPowder', name:'ChiliPowder',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FChiliPowder.png?alt=media&token=3fc7d5fd-01ca-4abd-beb7-561a6888b5bc'
    );


    }

      case 'Cloves' :{
        return      SpicesTypes (id: 'Cloves', name:'Cloves',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FCloves.png?alt=media&token=529a154d-6e17-473e-8db5-01a4da7746ea'
    );


    }

      case 'Coriander' :{
        return      SpicesTypes (id: 'Coriander', name:'Coriander',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FCoriander.png?alt=media&token=98176571-6c9c-4890-a665-142341f8e642'
    );


    }

      case 'Cumin' :{
        return      SpicesTypes (id: 'Cumin', name:'Cumin',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FCumin.png?alt=media&token=735e415a-c2dc-49f8-a38f-bf49c2048baf'
    );


    }

      case 'CurryPowder' :{
        return      SpicesTypes (id: 'CurryPowder', name:'CurryPowder',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FCurryPowder.png?alt=media&token=04602526-830a-409c-9543-ff1f4320c1c2'
    );


    }

      case 'Fenugreek' :{
        return      SpicesTypes (id: 'Fenugreek', name:'Fenugreek',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FFenugreek.png?alt=media&token=f8977b6e-5114-4f83-b527-99d2f6ccb8c7'
    );


    }

      case 'MustardSeeds' :{
        return      SpicesTypes (id: 'MustardSeeds', name:'MustardSeeds',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FMustardSeeds.png?alt=media&token=69ffe2dc-f6ed-437e-9a8e-eb36e07fbec2'
    );


    }

      case 'Nutmeg' :{
        return      SpicesTypes (id: 'Nutmeg', name:'Nutmeg',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FNutmeg.png?alt=media&token=732cf808-b6d8-4212-a07d-43ca29ef0e7d'
    );


    }

      case 'Paprika' :{
        return      SpicesTypes (id: 'Paprika', name:'Paprika',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FPaprika.png?alt=media&token=7b37640a-906e-4092-90e9-d5dca234646e'
    );


    }

      case 'Saffron' :{
        return      SpicesTypes (id: 'Saffron', name:'Saffron',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FSaffron.png?alt=media&token=dcca2099-34c6-4c49-b722-49c919328db8'
    );


    }

      case 'Turmeric' :{
        return      SpicesTypes (id: 'Turmeric', name:'Turmeric',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FTurmeric.png?alt=media&token=35c8640b-f80e-46f9-b8ff-308bf2bb26a6'
    );


    }

      case 'cinnamon' :{
        return      SpicesTypes (id: 'cinnamon', name:'cinnamon',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2Fcinnamon.png?alt=media&token=65221925-c205-4216-9afa-e4ef5dcbd67c'
    );


    }

      case 'pepperPowder' :{
        return      SpicesTypes (id: 'pepperPowder', name:'pepperPowder',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FpepperPowder.png?alt=media&token=93aa2a2d-f759-4215-822a-9c6f3b90522b'
    );


    }


    }
    return      SpicesTypes (id: 'pepperPowder', name:'pepperPowder',imageUrl:
    'https://firebasestorage.googleapis.com/v0/b/souq-alex.appspot.com/o/spices%2FpepperPowder.png?alt=media&token=93aa2a2d-f759-4215-822a-9c6f3b90522b'
    );

  }

}