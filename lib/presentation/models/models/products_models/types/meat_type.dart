class MeatTypes {
  String id;
  String name;
  String imageName;

  MeatTypes({required this.id, required this.name, required this.imageName,});

  static List<MeatTypes> getRoomCategories(){
    return [
      MeatTypes (id: 'beef', name:'beef',imageName: 'beef.png' ),

      MeatTypes (id:'chicken', name:'chicken',imageName:'chicken.png' ),

      MeatTypes (id: 'duck' , name:'duck',imageName:  'duck.png'),

      MeatTypes (id: 'fish', name:'fish',imageName:  'fish.png'),

      MeatTypes (id: 'goat', name:'goat',imageName: 'goat.png'),

      MeatTypes (id: 'pork', name:'pork',imageName: 'pork.png'),






    ];
  }


  static MeatTypes getCategoryById(String id){

    switch(id){
      case 'beef' :{
        return
          MeatTypes (id: 'beef', name:'beef',imageName: 'beef.png' );
      }
      case 'chicken':{
        return
          MeatTypes (id:'chicken', name:'chicken',imageName:'chicken.png' );
      }
      case 'duck':{
        return
          MeatTypes (id: 'duck' , name:'duck',imageName:  'duck.png');
      }
      case 'fish':{
        return
          MeatTypes (id: 'fish', name:'fish',imageName:  'fish.png');
      }
      case 'goat':{
        return
          MeatTypes (id: 'goat', name:'goat',imageName: 'goat.png');
      }

      case 'pork':{
        return
          MeatTypes (id: 'pork', name:'pork',imageName: 'pork.png');
      }
      




    }
    return
      MeatTypes (id: 'beef', name:'beef',imageName: 'beef.png' );

  }

}