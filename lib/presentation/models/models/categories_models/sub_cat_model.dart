
class SubCategories{
  static const String collectionName='sub_categories';
  String? id;
  String? arabicName;
  String? englishName;
  String? description;

  SubCategories({this.id ,this.arabicName, this.englishName ,this.description,});

  SubCategories.fromFireStore(Map<String ,dynamic> data)
      :this(
    id: data['id'],
    arabicName: data['arabicName'],
    englishName: data['englishName'],

    description: data['description'],
  );

  Map <String ,dynamic> toFireStore(){
    return {
      'id': id,
      'arabicName':arabicName ,

      'englishName':englishName ,

      'description': description,
    };
  }

}