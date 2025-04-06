
///**///******************************************************
class OrderModel {
  static const String collectionName = 'order';
  String? id;
  String? arabicName;
  String? englishName;
  String? description;
  String? imageUrl;
  String? catId;
  String? price;
  String? priceDes;
  double? size;
  double? totalPrice;
  String? unit;
  String? englishUnit;
  DateTime? dateTime;
  String? categoryId;
  String? subCategoryId;
  String? arabicCoin;
  String? englishCoin;




  OrderModel({
    this.id ,this.arabicName,this.englishName ,this.description,this.catId ,this.priceDes,required this.dateTime,
    this.unit,this.englishUnit,this.totalPrice,this.arabicCoin,this.englishCoin,
    required this.imageUrl,required this.price ,required this.size,required this.categoryId,required this.subCategoryId,
  }

      );

  OrderModel.fromFireStore (Map <String,dynamic> data)  {
    id=data['id'];
    arabicName=data['arabicName'];
    englishName=data['englishName'];
    imageUrl=data['imageUrl'];
    catId=data['catId'];
    description=data['description'];
    price=data['price'];
    priceDes=data['priceDes'];
    size=data['size'];
    totalPrice=data['totalPrice'];
    unit=data['unit'];
    englishUnit=data['englishUnit'];
    dateTime= DateTime.fromMillisecondsSinceEpoch(data['dateTime']);
    categoryId=data['categoryId'];
    subCategoryId=data['subCategoryId'];
    arabicCoin=data['arabicCoin'];
    englishCoin=data['englishCoin'];
  }

  Map <String ,dynamic> toFireStore(){
    return {
      'id': id,
      'arabicName':arabicName ,
      'englishName':englishName ,
      'description': description,
      'catId': catId,
      'imageUrl': imageUrl,
      'price': price,
      'priceDes': priceDes,
      'size': size,
      'totalPrice': totalPrice,
      'dateTime': dateTime!.millisecondsSinceEpoch,
      'unit': unit,
      'englishUnit': englishUnit,
      'categoryId': categoryId,
      'subCategoryId': subCategoryId,
      'arabicCoin': arabicCoin,
      'englishCoin': englishCoin,
    };
  }
}

