
class Categories{
  static const String collectionName='categories';
  String? id;
  String? arabicName;
  String? englishName;
  String? description;
  String? catId;

  Categories({
    this.id ,
    this.arabicName ,
    this.englishName,
    this.description,
    this.catId
  });

  Categories.fromFireStore(Map<String ,dynamic> data)
      :this(
    id: data['id'],
    arabicName: data['arabicName'],
    englishName: data['englishName'],
    description: data['description'],
    catId: data['catId'],
  );

  Map <String ,dynamic> toFireStore(){
    return {
      'id': id,
      'arabicName':arabicName ,
      'englishName':englishName ,
      'description': description,
      'catId': catId,
    };
  }

}