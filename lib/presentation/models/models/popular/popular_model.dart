
class PopularModel{
  static const String collectionName='popular';
  String? id;
  String? title;
  String? description;
  String? catId;
  String imageUrl;
  String price;
  String? priceDes;


  PopularModel({this.id ,this.title ,this.description,this.catId ,this.priceDes ,required this.imageUrl,required this.price});

  PopularModel.fromFireStore(Map<String ,dynamic> data)
      :this(
    id: data['id'],
    title: data['title'],
    description: data['description'],
    catId: data['catId'],
    imageUrl: data['imageUrl'],
    price: data['price'],
    priceDes: data['priceDes'],


  );

  Map <String ,dynamic> toFireStore(){
    return {
      'id': id,
      'title':title ,
      'description': description,
      'catId': catId,
      'imageUrl': imageUrl,
      'price': price,
      'priceDes': priceDes,


    };
  }

}