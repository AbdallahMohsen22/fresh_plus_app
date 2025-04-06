
class CitiesModel{
  static const String collectionName='cities';
  String? id;
  String? name;


  CitiesModel({this.id ,this.name});

  CitiesModel.fromFireStore(Map<String ,dynamic> data)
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