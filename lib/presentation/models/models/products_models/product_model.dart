/// ,required this.imageUrl,required this.price ,required this.size
class ProductModel {
  static const String collectionName = 'products';
  String? id;
  String? arabicName;
  String? englishName;
  String? description;
  String? imageUrl;
  String? catId;
  String? price;
  String? priceDes;
  String? oldSize;
  double? quantity;
  String? size;
  String? totalPrice;
  String? unit;
  String? englishUnit;
  DateTime? dateTime;
  String? categoryId;
  String? subCategoryId;
  String? arabicCoin;
  String? englishCoin;

  ProductModel({
    this.id,
    this.arabicName,
    this.englishName,
    this.description,
    this.catId,
    this.priceDes,
    this.quantity,
    required this.dateTime,
    this.unit,
    this.englishUnit,
    this.totalPrice,
    this.arabicCoin,
    this.englishCoin,
    required this.imageUrl,
    required this.price,
    required this.size,
    this.oldSize,
    required this.categoryId,
    required this.subCategoryId,
    
  });
  ProductModel.fromFireStore(Map<String, dynamic> data) {
    id = data['id'];
    arabicName = data['arabicName'];
    englishName = data['englishName'];
    imageUrl = data['imageUrl'];
    catId = data['catId'];
    description = data['description'];
    price = data['price'];
    priceDes = data['priceDes'];
    size = data['size'];
    quantity = data['quantity']==null?0.0: data['quantity'].toDouble();
    oldSize = data['oldSize'];
    totalPrice = data['totalPrice'];
    unit = data['unit'];
    englishUnit = data['englishUnit'];
    dateTime = DateTime.fromMillisecondsSinceEpoch(data['dateTime']);
    categoryId = data['categoryId'];
    subCategoryId = data['subCategoryId'];
    arabicCoin = data['arabicCoin'];
    englishCoin = data['englishCoin'];
  }

  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'arabicName': arabicName,
      'englishName': englishName,
      'description': description,
      'catId': catId,
      'imageUrl': imageUrl,
      'price': price,
      'priceDes': priceDes,
      'size': size,
      'oldSize': oldSize,
      'quantity': quantity,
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

  @override
  String toString() {
    return 'ProductModel(id: $id, arabicName: $arabicName, englishName: $englishName, description: $description, catId: $catId, price: $price, priceDes: $priceDes, size: $size, quantity: $quantity, oldSize: $oldSize, totalPrice: $totalPrice, unit: $unit, englishUnit: $englishUnit, dateTime: $dateTime, categoryId: $categoryId, subCategoryId: $subCategoryId, arabicCoin: $arabicCoin, englishCoin: $englishCoin, imageUrl: $imageUrl)';
  }
}
