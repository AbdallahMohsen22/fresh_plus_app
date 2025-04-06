class JuiceType {
  String id;
  String name;
  String imageName;

  JuiceType({required this.id, required this.name, required this.imageName,});

  static List<JuiceType> getRoomCategories(){
    return [
      JuiceType (id: 'apple', name:'apple',imageName: 'apple.png' ),

      JuiceType (id:'banana', name:'banana',imageName:'banana.png' ),

      JuiceType (id: 'guava' , name:'guava',imageName:  'guava.png'),

      JuiceType (id: 'lemon', name:'lemon',imageName:  'lemon.png'),

      JuiceType (id: 'mango', name:'mango',imageName: 'mango.png'),

      JuiceType (id: 'orange', name:'orange',imageName: 'orange.png'),

      JuiceType (id: 'pineapple', name:'pineapple',imageName: 'pineapple.png'),

      JuiceType (id: 'strawberry', name:'strawberry',imageName: 'strawberry.png'),

      JuiceType (id: 'tomato', name:'tomato',imageName: 'tomato.png'),

      JuiceType (id: 'watemellon', name:'watemellon',imageName: 'watemellon.png'),






    ];
  }


  static JuiceType getCategoryById(String id){

    switch(id){
      case 'apple' :{
        return
          JuiceType (id: 'apple', name:'apple',imageName: 'apple.png' );
      }
      case 'banana':{
        return
          JuiceType (id:'banana', name:'banana',imageName:'banana.png' );
      }
      case 'guava':{
        return
          JuiceType (id: 'guava' , name:'guava',imageName:  'guava.png');
      }
      case 'lemon':{
        return
          JuiceType (id: 'lemon', name:'lemon',imageName:  'lemon.png');
      }
      case 'mango':{
        return
          JuiceType (id: 'mango', name:'mango',imageName: 'mango.png');
      }

      case 'orange':{
        return
          JuiceType (id: 'orange', name:'orange',imageName: 'orange.png');
      }
      case 'pineapple':{
        return
          JuiceType (id: 'pineapple', name:'pineapple',imageName: 'pineapple.png');
      }

      case 'strawberry':{
        return
          JuiceType (id: 'strawberry', name:'strawberry',imageName: 'strawberry.png');
      }

      case 'tomato':{
        return
          JuiceType (id: 'tomato', name:'tomato',imageName: 'tomato.png');
      }

      case 'watemellon':{
        return
          JuiceType (id: 'watemellon', name:'watemellon',imageName: 'watemellon.png');
      }





    }
    return
      JuiceType (id: 'apple', name:'apple',imageName: 'apple.png' );

  }

}