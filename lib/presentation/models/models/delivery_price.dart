

class DeliveryPriceModel {
  static const String collectionName = 'deliveryPrice';
  String? id;
  String? price;
  DeliveryPriceModel(
      {
        this.id,
        this.price,
      });

  DeliveryPriceModel.fromFireStore (Map <String,dynamic> data)  {
    id=data['id'];
    price=data['price'];


  }

  Map <String ,dynamic> toFireStore(){
    return{
      'id': id,
      'price': price,
    };
  }


}