


/// ,required this.imageUrl,required this.price ,required this.size
class AddsModel{
  static const String collectionName='adds';
  String? id;
  String? arabicName;
  String? imageUrl;

  AddsModel({
    this.id ,this.arabicName,
    required this.imageUrl,
  }
      );

  AddsModel.fromFireStore (Map <String,dynamic> data)  {
    id=data['id'];
    arabicName=data['arabicName'];
    imageUrl=data['imageUrl'];

  }

  Map <String ,dynamic> toFireStore(){
    return {
      'id': id,
      'arabicName':arabicName ,
      'imageUrl': imageUrl,

    };
  }

}