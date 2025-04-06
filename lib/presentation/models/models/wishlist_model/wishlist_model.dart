
class WishlistProductModel{
  static const String collectionName='wishlist';
  String? wishId;
  String? id;
  String? title;
  String? description;
  String? catId;
  String imageUrl;
  String price;
  String? priceDes;


  WishlistProductModel({this.wishId,this.id ,this.title ,this.description,this.catId ,this.priceDes ,required this.imageUrl,required this.price});

  WishlistProductModel.fromFireStore(Map<String ,dynamic> data)
      :this(
    wishId: data['wishId'],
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
      'wishId': wishId,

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