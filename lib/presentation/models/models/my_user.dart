int uniqueNumber = 1;

class MyUser {
  static const String collectionName = 'users';
  String? id;
  int? userNumber;
  String? fullName;
  String? email;
  String? phoneNumber;
  String? countryId;
  String? countryName;
  String? cityID;
  String? cityName;
  String? address;
  double? latitude;
  double? longitude;
  MyUser({
    this.id,
    this.userNumber,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.countryId,
    this.countryName,
    this.cityID,
    this.cityName,
    this.address,
    this.latitude,
    this.longitude,


  });

  factory MyUser.fromFireStore(Map<String, dynamic>? data) {
    if (data == null) {
      return MyUser(); // Return a new instance with default values if data is null
    }
    return MyUser(
      id: data['id'] as String?,
      userNumber: data['userNumber'] as int?,

      fullName: data['fullName'] as String?,
      email: data['email'] as String?,
      phoneNumber: data['phoneNumber'] as String?,
      countryId: data['countryId'] as String?,
      countryName: data['countryName'] as String?,
      cityID: data['cityID'] as String?,
      cityName: data['cityName'] as String?,
      address: data['address'] as String?,
      latitude: data['latitude'] ,
      longitude: data['longitude'] ,



    );
  }
  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'userNumber': userNumber ?? uniqueNumber++,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'countryName': countryName,
      'countryId': countryId,
      'cityID': cityID,
      'cityName': cityName,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,

    };
  }

}