
class SpecialOffersModel{
  static const String collectionName='special_offers';
  String? id;
  String? title;
  String? description;
  String? catId;
  String imageUrl;
  String price;
  String? priceDes;


  SpecialOffersModel({this.id ,this.title ,this.description,this.catId ,this.priceDes ,required this.imageUrl,required this.price});

  SpecialOffersModel.fromFireStore(Map<String ,dynamic> data)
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