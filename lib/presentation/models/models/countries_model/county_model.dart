
class CountriesModel{
  static const String collectionName='countries';
  String? id;
  String? name;


  CountriesModel({this.id ,this.name});

  CountriesModel.fromFireStore(Map<String ,dynamic> data)
      :this(
    id: data['id'],
    name: data['title'],
  
  );

  Map <String ,dynamic> toFireStore(){
    return {
      'id': id,
      'title':name ,

    };
  }

}