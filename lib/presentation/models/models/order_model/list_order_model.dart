import '../products_models/product_model.dart';

class OrderListModel {
  static const String collectionName = 'OrdersList';
  String? id;
  String? userId;
  int? orderNumber;
  String? address;
  DateTime? dayOfOrder;
  String? userName;
  String? userPhone;
  DateTime? dateTime;
  double? latitude;
  double? longitude;
  List<dynamic>? productsList;
  String? orderTotalPrice;
  String? salesTax;
  String? time;
  String? priceWithoutTax;
  String? deliveryPrice;
  String? commercialRecord;
  String? taxNumber;
  String? isPaid;

  OrderListModel(
      {this.id,
      this.userId,
      this.orderNumber,
      this.dayOfOrder,
      this.address,
      this.userName,
      this.userPhone,
      this.dateTime,
      this.latitude,
      this.longitude,
      this.productsList,
      this.orderTotalPrice,
      this.salesTax,
      this.time,
      this.priceWithoutTax,
      this.deliveryPrice,
      this.commercialRecord,
      this.taxNumber,
      this.isPaid});

  OrderListModel.fromFireStore(Map<String, dynamic> data) {
    id = data['id'];
    userId = data['userId'];
    orderNumber = data['orderNumber'];
    deliveryPrice = data['deliveryPrice'];
    dayOfOrder = DateTime.fromMillisecondsSinceEpoch(data['dayOfOrder']);
    address = data['address'];
    userName = data['userName'];
    userPhone = data['userPhone'];
    dateTime = DateTime.fromMillisecondsSinceEpoch(data['dateTime']);
    latitude = data['latitude'];
    longitude = data['longitude'];
    productsList =
        data['productsList'].map((e) => ProductModel.fromFireStore(e)).toList();
    orderTotalPrice = data['orderTotalPrice'];
    salesTax = data['salesTax'];
    time = data['time'];
    priceWithoutTax = data['priceWithoutTax'];
    commercialRecord = data['commercialRecord'];
    taxNumber = data["taxNumber"];
    isPaid = data['isPaid'];
  }

  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'isPaid':isPaid,
      'userId': userId,
      'orderNumber': orderNumber,
      'deliveryPrice': deliveryPrice,
      'dayOfOrder': dayOfOrder!.millisecondsSinceEpoch,
      'address': address,
      'userName': userName,
      'userPhone': userPhone,
      'dateTime': dateTime!.millisecondsSinceEpoch,
      'latitude': latitude,
      'longitude': longitude,
      'productsList': productsList!.map((e) => e.toFireStore()).toList(),
      'orderTotalPrice': orderTotalPrice,
      'salesTax': salesTax,
      'time': time,
      'priceWithoutTax': priceWithoutTax,
      'commercialRecord': commercialRecord,
      'taxNumber': taxNumber,
    };
  }
}
