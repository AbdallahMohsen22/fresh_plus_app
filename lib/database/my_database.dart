import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:new_fresh_plus/core/utils/app_strings.dart';
import 'package:new_fresh_plus/core/utils/date_utils.dart';
import 'package:new_fresh_plus/presentation/models/models/add_to_bag_models.dart';
import 'package:new_fresh_plus/presentation/models/models/delivery_price.dart';
import 'package:new_fresh_plus/presentation/models/models/wishlist_model/wishlist_model.dart';
import '../../core/utils/constants.dart';
import '../presentation/cubit/app_cubit/home_cubit.dart';
import '../presentation/models/models/adds_model.dart';
import '../presentation/models/models/categories_models/categories_model.dart';
import '../presentation/models/models/categories_models/sub_cat_model.dart';
import '../presentation/models/models/cities_models/cities_model.dart';
import '../presentation/models/models/countries_model/county_model.dart';
import '../presentation/models/models/my_user.dart';
import '../presentation/models/models/order_model/list_order_model.dart';
import '../presentation/models/models/order_model/order_model.dart';
import '../presentation/models/models/popular/popular_model.dart';
import '../presentation/models/models/products_models/product_model.dart';
import '../presentation/models/models/special_offers_model/special_offers_model.dart';

class MyDataBase {
  static CollectionReference<MyUser> getUsersCollections() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .withConverter<MyUser>(
            fromFirestore: (doc, _) => MyUser.fromFireStore(doc.data()!),
            toFirestore: (user, options) => user.toFireStore());
  }

  ///check duplicated username
  static Future<bool> isDuplicateUniqueName(String uniqueName) async {
    QuerySnapshot query = await FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .where('userName', isEqualTo: uniqueName)
        .get();
    return query.docs.isNotEmpty;
  }

  ///insert user
  static Future<MyUser?> insertUser(MyUser user) async {
    var collection = getUsersCollections();
    var docRef = collection.doc(user.id);
    var res = await docRef.set(user);
    return user;
  }

  ///get user
  static Future<MyUser?> getUserById(String uid) async {
    var collection = getUsersCollections();
    var docRef = collection.doc(uid);
    var res = await docRef.get();
    return res.data();
  }

  static Future<void> updateUserClass(
    MyUser user, {
    required String fullName,
    required String email,
    required String phoneNumber,
    required String address,
    required double? lat,
    required double? long,
  }) {
    user.fullName = fullName;
    user.email = email;
    user.phoneNumber = phoneNumber;
    user.address = address;
    user.latitude = lat;
    user.longitude = long;
    return getUsersCollections().doc(user.id).set(user);
  }

  ///get all users
  static Stream<QuerySnapshot<MyUser>> getAllUserRealCollection() {
    return getUsersCollections()
        .where('id', isNotEqualTo: SharedData.user!.id)
        .snapshots();
  }

  static Stream<QuerySnapshot<MyUser>> getUserByCityRealCollection(
      String cityId) {
    return getUsersCollections().where('cityID', isEqualTo: cityId).snapshots();
  }

  /// order

  static CollectionReference<ProductModel> getOrderCollections() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .doc(SharedData.user!.id)
        .collection(OrderModel.collectionName)
        .withConverter<ProductModel>(
            fromFirestore: (doc, _) => ProductModel.fromFireStore(doc.data()!),
            toFirestore: (list, options) => list.toFireStore());
  }

  static Future<void> clearCart() async {
    // Get all documents in the cart collection
    final querySnapshot = await getOrderCollections().get();

    // Delete each document
    for (final doc in querySnapshot.docs) {
      await doc.reference.delete();
    }
  }

  static Future<void> createOrderModel(ProductModel wishlistProduct) {
    var docRef = getOrderCollections().doc();
    wishlistProduct.id = docRef.id;
    return docRef.set(wishlistProduct);
  }

  static Stream<QuerySnapshot<ProductModel>> getOrderProducts() {
    return getOrderCollections().snapshots();
  }

  static Future<void> deleteOrderProducts(String orderId) {
    var taskDoc = getOrderCollections().doc(orderId);
    return taskDoc.delete();
  }

  //********
  ///get add bag
  static CollectionReference<ProductModel> getAddBagCollections() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .doc(SharedData.user!.id)
        .collection(AddToBagModel.collectionName)
        .withConverter<ProductModel>(
            fromFirestore: (doc, _) => ProductModel.fromFireStore(doc.data()!),
            toFirestore: (list, options) => list.toFireStore());
  }

  static Future<void> createAddToBag(ProductModel addToBag) {
    var docRef = getAddBagCollections().doc();
    addToBag.id = docRef.id;
    return docRef.set(addToBag);
  }

  static Stream<QuerySnapshot<ProductModel>> getAddToBagProducts() {
    return getAddBagCollections().snapshots();
  }

  static Future<void> deleteAddToBag(String addBagId) {
    var taskDoc = getAddBagCollections().doc(addBagId);
    return taskDoc.delete();
  }

  ///*****************************
  ///get wishlist
  static CollectionReference<ProductModel> getWishListCollections() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .doc(SharedData.user!.id)
        .collection(WishlistProductModel.collectionName)
        .withConverter<ProductModel>(
            fromFirestore: (doc, _) => ProductModel.fromFireStore(doc.data()!),
            toFirestore: (list, options) => list.toFireStore());
  }

  static Future<void> createWishlist(ProductModel wishlistProduct) {
    var docRef = getWishListCollections().doc();
    wishlistProduct.id = docRef.id;
    return docRef.set(wishlistProduct);
  }

  static Stream<QuerySnapshot<ProductModel>> getWishlistProducts() {
    return getWishListCollections().snapshots();
  }

  static Future<void> deleteWishlist(String wishlistProductId) {
    var taskDoc = getWishListCollections().doc(wishlistProductId);
    return taskDoc.delete();
  }

  ///*********************

  ///countries
  static CollectionReference<CountriesModel> getCountriesCollections() {
    return FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .withConverter<CountriesModel>(
            fromFirestore: (doc, _) =>
                CountriesModel.fromFireStore(doc.data()!),
            toFirestore: (cat, options) => cat.toFireStore());
  }

  static Future<void> createCountry(CountriesModel country) {
    var docRef = getCountriesCollections().doc();
    country.id = docRef.id;
    return docRef.set(country);
  }

  ///cities
  static CollectionReference<CitiesModel> getCitiesCollections(
      String countryId) {
    return FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .withConverter<CitiesModel>(
            fromFirestore: (doc, _) => CitiesModel.fromFireStore(doc.data()!),
            toFirestore: (cat, options) => cat.toFireStore());
  }

  static Future<void> createCity(CitiesModel city, String countryId) {
    var docRef = getCitiesCollections(countryId).doc();
    city.id = docRef.id;
    return docRef.set(city);
  }

  ///***************

  /// Admin Orders

  static CollectionReference<ProductModel> getAdminOrdersCollections(
      String countryId, String cityId) {
    return FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(OrderModel.collectionName)
        .withConverter<ProductModel>(
            fromFirestore: (doc, _) => ProductModel.fromFireStore(doc.data()!),
            toFirestore: (cat, options) => cat.toFireStore());
  }

  static Future<void> createOrderForAdmin(
      ProductModel order, String countryId, String cityId) {
    var docRef = getAdminOrdersCollections(countryId, cityId).doc();
    order.id = docRef.id;
    return docRef.set(order);
  }

  static Future<List<ProductModel>> getTasks(
      DateTime dateTime, String countryId, String cityId) async {
    var querySnapshot = await getAdminOrdersCollections(countryId, cityId)
        .where('dateTime',
            isEqualTo: dateTime.extractDateOnly().millisecondsSinceEpoch)
        .get();
    var tasksList = querySnapshot.docs.map((doc) => doc.data()).toList();
    return tasksList;
  }

  static Stream<QuerySnapshot<ProductModel>> getAdminOrderList(
      String countryId, String cityId, DateTime dateTime) {
    return getAdminOrdersCollections(countryId, cityId)
        .where('dateTime',
            isEqualTo: dateTime.extractDateOnly().millisecondsSinceEpoch)
        .snapshots();
  }

  static Future<void> deleteAdminOrder(
      String countryId, String cityId, ProductModel product) {
    var taskDoc = getAdminOrdersCollections(countryId, cityId).doc(product.id);
    return taskDoc.delete();
  }

  ///*************************************************

  ///delivery salary
  static CollectionReference<DeliveryPriceModel> getDeliveryPriceCollections(
      String countryId, String cityId) {
    return FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(Categories.collectionName)
        .withConverter<DeliveryPriceModel>(
            fromFirestore: (doc, _) =>
                DeliveryPriceModel.fromFireStore(doc.data()!),
            toFirestore: (cat, options) => cat.toFireStore());
  }

  static Future<void> createDelivery(
      DeliveryPriceModel deliveryPrice, String countryId, String cityId) {
    var docRef = getDeliveryPriceCollections(countryId, cityId).doc();
    deliveryPrice.id = docRef.id;
    return docRef.set(deliveryPrice);
  }

  ///categories
  static CollectionReference<Categories> getCategoriesCollections(
      String countryId, String cityId) {
    return FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(Categories.collectionName)
        .withConverter<Categories>(
            fromFirestore: (doc, _) => Categories.fromFireStore(doc.data()!),
            toFirestore: (cat, options) => cat.toFireStore());
  }

  static Future<void> createCategory(
      Categories category, String countryId, String cityId) {
    var docRef = getCategoriesCollections(countryId, cityId).doc();
    category.id = docRef.id;
    return docRef.set(category);
  }

  static Future<List<Categories>> loadCategory(
      String countryId, String cityId) async {
    var querySnapshot = await getCategoriesCollections(countryId, cityId).get();
    var lRoom = querySnapshot.docs
        .map((queryDocSnapshot) => queryDocSnapshot.data())
        .toList();
    return lRoom;
  }

  static Stream<QuerySnapshot<Categories>> getCategoriesList(
      String countryId, String cityId) {
    return getCategoriesCollections(countryId, cityId).snapshots();
  }

  static Future<void> deleteCategory(
      String countryId, String cityId, String catId) {
    var taskDoc = getCategoriesCollections(countryId, cityId).doc(catId);
    return taskDoc.delete();
  }

  static Future<void> deleteCat(
      String countryId, String cityId, Categories catId) {
    var taskDoc = getCategoriesCollections(countryId, cityId).doc(catId.id);
    return taskDoc.delete();
  }

  /// sub categore
  static CollectionReference<SubCategories> getSubCategoriesCollections(
      String countryId, String cityId, String catId) {
    return FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(Categories.collectionName)
        .doc(catId)
        .collection(SubCategories.collectionName)
        .withConverter<SubCategories>(
            fromFirestore: (doc, _) => SubCategories.fromFireStore(doc.data()!),
            toFirestore: (cat, options) => cat.toFireStore());
  }

  static Future<void> createSubCategory(SubCategories subCategory,
      String countryId, String cityId, String catId) {
    var docRef = getSubCategoriesCollections(countryId, cityId, catId).doc();
    subCategory.id = docRef.id;
    return docRef.set(subCategory);
  }

  static Stream<QuerySnapshot<SubCategories>> getSubCategoriesList(
      String countryId, String cityId, String catId) {
    return getSubCategoriesCollections(countryId, cityId, catId).snapshots();
  }

  static Future<void> deleteSubCategory(
      String countryId, String cityId, String catId, SubCategories SubCat) {
    var taskDoc =
        getSubCategoriesCollections(countryId, cityId, catId).doc(SubCat.id);
    return taskDoc.delete();
  }

  ///**************************
  ///products in sub category
  static CollectionReference<ProductModel> getProductSubCatCollection(
      String countryId, String cityId, String catId, String subCatId) {
    var tasksCollection = FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(Categories.collectionName)
        .doc(catId)
        .collection(SubCategories.collectionName)
        .doc(subCatId)
        .collection(ProductModel.collectionName)
        .withConverter<ProductModel>(
          fromFirestore: (snapshot, option) =>
              ProductModel.fromFireStore(snapshot.data()!),
          toFirestore: (comment, option) => comment.toFireStore(),
        );
    return tasksCollection;
  }

  static Future<void> insertProductSubCat(String countryId, String cityId,
      String catId, String subCatId, ProductModel product) {
    var tasksCollection =
        getProductSubCatCollection(countryId, cityId, catId, subCatId);
    var doc = tasksCollection.doc();
    product.dateTime = product.dateTime?.extractDateOnly();
    product.totalPrice =
        product.priceDes == '' ? product.price! : product.priceDes!;
    //double.parse():double.parse();
    product.id = doc.id;
    return doc.set(product);
  }

  static Stream<QuerySnapshot<ProductModel>> getProductSubCatRealCollection(
      String countryId, String cityId, String catId, String subCatId) {
    return getProductSubCatCollection(countryId, cityId, catId, subCatId)
        .snapshots();
  }

  static Future<void> deleteProductSubCat(String countryId, String cityId,
      String catId, String subCatId, String prodId) {
    var taskDoc = getProductSubCatCollection(countryId, cityId, catId, subCatId)
        .doc(prodId);
    return taskDoc.delete();
  }

  static Stream<QuerySnapshot<ProductModel>>
      getSearchArabicProductSubCatRealCollection(String countryId,
          String cityId, String catId, String subCatId, String searchKey) {
    return getProductSubCatCollection(countryId, cityId, catId, subCatId)
        .where('arabicName', isGreaterThanOrEqualTo: searchKey)
        .snapshots();
  }

  static Stream<QuerySnapshot<ProductModel>>
      getSearchEnglishProductSubCatRealCollection(String countryId,
          String cityId, String catId, String subCatId, String searchKey) {
    return getProductSubCatCollection(countryId, cityId, catId, subCatId)
        .where('englishName', isGreaterThanOrEqualTo: searchKey)
        .snapshots();
  }

  static Future<void> updateProductSubCat(
    ProductModel product, {
    required String countryId,
    required String cityId,
    required String catId,
    required String subCatId,
    required String arabicName,
    required String englishName,
    required String description,
    required String price,
    required String priceDes,
    required String unit,
    required String englishUnit,
    required String englishCoin,
    required String arabicCoin,
  }) {
    product.arabicName = arabicName;
    product.englishName = englishName;
    product.description = description;
    product.price = price;
    product.priceDes = priceDes;
    product.unit = unit;
    product.englishUnit = englishUnit;
    product.englishCoin = englishCoin;
    product.arabicCoin = arabicCoin;
    return getProductSubCatCollection(countryId, cityId, catId, subCatId)
        .doc(product.id)
        .set(product);
  }

  ///**********************************************
  /// products
  static CollectionReference<ProductModel> getProductCollection(
      String countryId, String cityId, String catId) {
    var tasksCollection = FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(Categories.collectionName)
        .doc(catId)
        .collection(ProductModel.collectionName)
        .withConverter<ProductModel>(
          fromFirestore: (snapshot, option) =>
              ProductModel.fromFireStore(snapshot.data()!),
          toFirestore: (comment, option) => comment.toFireStore(),
        );
    return tasksCollection;
  }

  ///insert products
  static Future<void> insertProduct(
      String countryId, String cityId, String catId, ProductModel product) {
    var tasksCollection = getProductCollection(countryId, cityId, catId);
    var doc = tasksCollection.doc();
    product.dateTime = product.dateTime?.extractDateOnly();
    product.totalPrice =
        product.priceDes == '' ? product.price! : product.priceDes!;
    //double.parse(product.price!):double.parse(product.priceDes!);
    product.id = doc.id;
    product.oldSize = product.size;
    return doc.set(product);
  }

  ///get products
  static Stream<QuerySnapshot<ProductModel>> getProductRealCollection(
      String countryId, String cityId, String catId) {
    return getProductCollection(countryId, cityId, catId).snapshots();
  }

  ///delete products
  static Future<void> deleteProduct(
      String countryId, String cityId, String catId, String prodId) {
    var taskDoc = getProductCollection(countryId, cityId, catId).doc(prodId);
    return taskDoc.delete();
  }

  static Stream<QuerySnapshot<ProductModel>>
      getSearchArabicProductRealCollection(
          String countryId, String cityId, String catId, String searchKey) {
    return getProductCollection(countryId, cityId, catId)
        .where('arabicName', isGreaterThanOrEqualTo: searchKey)
        .snapshots();
  }

  static Stream<QuerySnapshot<ProductModel>>
      getSearchEnglishProductRealCollection(
          String countryId, String cityId, String catId, String searchKey) {
    return getProductCollection(countryId, cityId, catId)
        .where('englishName', isGreaterThanOrEqualTo: searchKey)
        .snapshots();
  }

  /// special products
  static CollectionReference<ProductModel> getSpecialOffersCollection(
      String countryId, String cityId) {
    var tasksCollection = FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(SpecialOffersModel.collectionName)
        .withConverter<ProductModel>(
          fromFirestore: (snapshot, option) =>
              ProductModel.fromFireStore(snapshot.data()!),
          toFirestore: (comment, option) => comment.toFireStore(),
        );
    return tasksCollection;
  }

  ///insert products
  static Future<void> insertSpecialProduct(
      String countryId, String cityId, ProductModel product) {
    var tasksCollection = getSpecialOffersCollection(countryId, cityId);
    var doc = tasksCollection.doc();
    product.id = doc.id;
    return doc.set(product);
  }

  ///get products
  static Stream<QuerySnapshot<ProductModel>> getSpecialProductRealCollection(
      String countryId, String cityId) {
    return getSpecialOffersCollection(countryId, cityId).snapshots();
  }

  ///delete products
  static Future<void> deleteSpecialProduct(
      String productId, String countryId, String cityId) {
    var taskDoc = getSpecialOffersCollection(countryId, cityId).doc(productId);
    return taskDoc.delete();
  }

  ///**********************************************************************************
  /// most order in cat
  static CollectionReference<ProductModel> getMostOrderInCatCollection(
      String countryId, String cityId, String catId) {
    var tasksCollection = FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(Categories.collectionName)
        .doc(catId)
        .collection(AppStrings.addToMostOrderCat)
        .withConverter<ProductModel>(
          fromFirestore: (snapshot, option) =>
              ProductModel.fromFireStore(snapshot.data()!),
          toFirestore: (comment, option) => comment.toFireStore(),
        );
    return tasksCollection;
  }

  ///get mostOrderProducts
  static Stream<QuerySnapshot<ProductModel>> getStreamMostOrderInCatCollection(
      String countryId, String cityId, String catId) {
    return getMostOrderInCatCollection(countryId, cityId, catId).snapshots();
  }

  ///delete MostOrderProducts
  static Future<void> deleteMostOrderInCat(
      String productId, String countryId, String cityId, String catId) {
    var taskDoc =
        getMostOrderInCatCollection(countryId, cityId, catId).doc(productId);
    return taskDoc.delete();
  }

  ///**********************************************************************************
  /// most order in subcat
  static CollectionReference<ProductModel> getMostOrderInSubCatCollection(
      String countryId, String cityId, String catId, String subCatId) {
    var tasksCollection = FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(Categories.collectionName)
        .doc(catId)
        .collection(SubCategories.collectionName)
        .doc(subCatId)
        .collection(AppStrings.addToMostOrderSubCat)
        .withConverter<ProductModel>(
          fromFirestore: (snapshot, option) =>
              ProductModel.fromFireStore(snapshot.data()!),
          toFirestore: (comment, option) => comment.toFireStore(),
        );
    return tasksCollection;
  }

  ///get mostOrderProducts
  static Stream<QuerySnapshot<ProductModel>>
      getStreamMostOrderInSubCatCollection(
          String countryId, String cityId, String catId, String subCatId) {
    return getMostOrderInSubCatCollection(countryId, cityId, catId, subCatId)
        .snapshots();
  }

  ///delete MostOrderProducts
  static Future<void> deleteMostOrderInSubCat(String productId,
      String countryId, String cityId, String catId, String subCatId) {
    var taskDoc =
        getMostOrderInSubCatCollection(countryId, cityId, catId, subCatId)
            .doc(productId);
    return taskDoc.delete();
  }

  ///Copy Doc With id ************************** IMPORTANT *******************

  static Future<void> copyDocumentWithSameId(
    String sourceCollectionPath,
    String documentId,
    String destinationCollectionPath,
  ) async {
    var sourceDocument =
        FirebaseFirestore.instance.doc('$sourceCollectionPath/$documentId');
    var sourceSnapshot = await sourceDocument.get();

    if (sourceSnapshot.exists) {
      var data = sourceSnapshot.data();
      print(data?["quantity"]);

      if ((data?["quantity"] ?? 0) < 1) {
        Constants.showToast(
            msg: 'لا يوجد كميه لهذا المنتج ${data?["quantity"]}');

        return;
      }
      //sourceSnapshot.reference.update({"quantity": FieldValue.increment(-1)});

      var destinationDocument = FirebaseFirestore.instance
          .doc('$destinationCollectionPath/$documentId');
      await destinationDocument.set(data!);
    } else {}
  }

  static void copyAllDocuments(
      String sourceCollectionPath, String destinationCollectionPath) async {
    // Get a reference to the Firestore database
    final firestore = FirebaseFirestore.instance;

    // Get a reference to the source collection
    final sourceCollection = firestore.collection(sourceCollectionPath);
    final destinationCollection =
        firestore.collection(destinationCollectionPath);

    // Get all the documents in the source collection
    final documents = await sourceCollection.get();

    // Get an iterable of the documents
    final iterableDocuments = documents.docs;

    // Loop through the documents and add each document to the destination collection
    for (var document in iterableDocuments) {
      final documentData = document.data();

      // Get a reference to the document in the destination collection with the same ID
      final destinationDocument = destinationCollection.doc(document.id);

      // Get the document from the destination collection
      final destinationDocumentSnapshot = await destinationDocument.get();

      // Check if the document exists
      if (destinationDocumentSnapshot.exists) {
        // Merge the data from the source document into the destination document
        await destinationDocument.update({
          ...documentData,
        });
      } else {
        // The document does not exist, so create it
        await destinationDocument.set(documentData);
      }
    }
    Constants.showToast(msg: 'Order Successfully');
  }

  static Future<void> updateProduct(
    ProductModel product, {
    required String countryId,
    required String cityId,
    required String catId,
    required String arabicName,
    required String englishName,
    required String arabicCoin,
    required String englishCoin,
    required String englishUnit,
    required String description,
    required String price,
    required String priceDes,
    required double quantity,
    required String arabicUnit,
  }) {
    product.arabicName = arabicName;
    product.englishName = englishName;
    product.description = description;
    product.price = price;
    product.priceDes = priceDes;
    product.quantity = quantity;
    product.unit = arabicUnit;
    product.englishUnit = englishUnit;
    product.arabicCoin = arabicCoin;
    product.englishCoin = englishCoin;
    return getProductCollection(countryId, cityId, catId)
        .doc(product.id)
        .set(product);
  }

  static Future<void> updateProductWishlist(
    ProductModel product, {
    required String arabicName,
    required String englishName,
    required String description,
    required String price,
    required String priceDes,
    required String unit,
    required String englishUnit,
    required String englishCoin,
    required String arabicCoin,
  }) {
    product.arabicName = arabicName;
    product.englishName = englishName;
    product.description = description;
    product.price = price;
    product.priceDes = priceDes;
    product.unit = unit;
    product.englishUnit = englishUnit;
    product.englishCoin = englishCoin;
    product.arabicCoin = arabicCoin;
    return getWishListCollections().doc(product.id).set(product);
  }

  static Future<void> updateProductSpecialOffers(
    ProductModel product, {
    required String countryId,
    required String cityId,
    required String arabicName,
    required String englishName,
    required String description,
    required String price,
    required String priceDes,
    required String unit,
    required String englishUnit,
    required String englishCoin,
    required String arabicCoin,
  }) {
    product.arabicName = arabicName;
    product.englishName = englishName;
    product.description = description;
    product.price = price;
    product.priceDes = priceDes;
    product.unit = unit;
    product.englishUnit = englishUnit;
    product.englishCoin = englishCoin;
    product.arabicCoin = arabicCoin;

    return getSpecialOffersCollection(countryId, cityId)
        .doc(product.id)
        .set(product);
  }

  static Future<void> updateProductAddToBag(
    ProductModel product, {
    required String arabicName,
    required String englishName,
    required String description,
    required String price,
    required String priceDes,
    required String unit,
    required String englishUnit,
    required String englishCoin,
    required String arabicCoin,
  }) {
    product.arabicName = arabicName;
    product.englishName = englishName;
    product.description = description;
    product.price = price;
    product.priceDes = priceDes;
    product.unit = unit;
    product.englishUnit = englishUnit;
    product.englishCoin = englishCoin;
    product.arabicCoin = arabicCoin;

    return getAddBagCollections().doc(product.id).set(product);
  }

  static Future<void> updateProductPopular(
    ProductModel product, {
    required String countryId,
    required String cityId,
    required String arabicName,
    required String englishName,
    required String description,
    required String price,
    required String priceDes,
    required String unit,
    required String englishUnit,
    required String englishCoin,
    required String arabicCoin,
  }) {
    product.arabicName = arabicName;
    product.englishName = englishName;
    product.description = description;
    product.price = price;
    product.priceDes = priceDes;
    product.unit = unit;
    product.englishUnit = englishUnit;
    product.englishCoin = englishCoin;
    product.arabicCoin = arabicCoin;

    return getPopularCollection(countryId, cityId).doc(product.id).set(product);
  }

  static Future<void> updateOrder(
    ProductModel product, {
    required String title,
    required String description,
    required String price,
    required String priceDes,
    required String size,
    required DateTime dateTime,
    required String totalPrice,
    required String englishUnit,
    required String englishCoin,
    required String arabicCoin,
  }) {
    product.arabicName = title;
    product.description = description;
    product.price = price;
    product.priceDes = priceDes;
    product.size = size;
    product.dateTime = dateTime;
    product.totalPrice = totalPrice;
    product.englishUnit = englishUnit;
    product.englishCoin = englishCoin;
    product.arabicCoin = arabicCoin;

    return getOrderCollections().doc(product.id).set(product);
  }

  static CollectionReference<ProductModel> getPopularCollection(
      String countryId, String cityId) {
    var tasksCollection = FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(PopularModel.collectionName)
        .withConverter<ProductModel>(
          fromFirestore: (snapshot, option) =>
              ProductModel.fromFireStore(snapshot.data()!),
          toFirestore: (comment, option) => comment.toFireStore(),
        );
    return tasksCollection;
  }

  ///insert products
  static Future<void> insertPopularProduct(
      String countryId, String cityId, ProductModel product) {
    var tasksCollection = getPopularCollection(countryId, cityId);
    var doc = tasksCollection.doc();
    product.id = doc.id;
    return doc.set(product);
  }

  ///get products
  static Stream<QuerySnapshot<ProductModel>> getPopularRealCollection(
      String countryId, String cityId) {
    return getPopularCollection(countryId, cityId).snapshots();
  }

  ///delete products
  static Future<void> deletePopularProduct(
      String productId, String countryId, String cityId) {
    var taskDoc = getPopularCollection(countryId, cityId).doc(productId);
    return taskDoc.delete();
  }

  ///*************
  ///test order admin

  static CollectionReference<OrderListModel> getAdminOrdersTestCollections(
      String countryId, String cityId) {
    return FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(OrderListModel.collectionName)
        .withConverter<OrderListModel>(
            fromFirestore: (doc, _) =>
                OrderListModel.fromFireStore(doc.data()!),
            toFirestore: (cat, options) => cat.toFireStore());
  }

  static int _currentOrderNumber = 1;

  static Future<bool> createByListOrderForAdmin(
      OrderListModel order, String countryId, String cityId) async {
    var docRef = getAdminOrdersTestCollections(countryId, cityId).doc();
    var ref = FirebaseFirestore.instance.collection("configs").doc("values");
    var values = await ref.get();
    int ordersCount = values.data()!["ordersCount"];

    order.id = docRef.id;
    order.dayOfOrder = order.dayOfOrder!.extractDateOnly();
    _currentOrderNumber = ordersCount;
    order.orderNumber = ordersCount;

    _currentOrderNumber++;
    order.dateTime = order.dateTime!.extractDateOnly();
    bool isSuccess = true;
    for (ProductModel item in order.productsList!) {
      var sourceSnapshot =
          await getProductCollection(countryId, cityId, item.categoryId!)
              .doc(item.id)
              .get();
      if (sourceSnapshot.exists) {
        var data = sourceSnapshot.data();
        print(data?.quantity);

        if ((data?.quantity ?? 0) < double.parse(item.size ?? '0')) {
          isSuccess = false;
          Constants.showToast(
              msg:
                  ' ${item.arabicName} لا يوجد كميه لهذا المنتج ${data?.quantity ?? 0}');

          return false;
        }
      }
    }
    if (!isSuccess) {
      return false;
    }
    for (ProductModel item in order.productsList!) {
      getProductCollection(countryId, cityId, item.categoryId!)
          .doc(item.id)
          .update({
        "quantity": FieldValue.increment(-double.parse(item.size ?? '0'))
      });
      getSpecialOffersCollection(countryId,cityId).doc(item.id).update(
          {"quantity": FieldValue.increment(-double.parse(item.size ?? '0'))});
    }
    ref.update({"ordersCount": FieldValue.increment(1)});

    await docRef.set(order);
    return true;
  }

  static Stream<QuerySnapshot<OrderListModel>> getAdminTestOrderList(
      String countryId, String cityId, DateTime dateTime) {
    return getAdminOrdersTestCollections(countryId, cityId)
        .where('dateTime',
            isEqualTo: dateTime.extractDateOnly().millisecondsSinceEpoch)
        .orderBy('orderNumber', descending: true)
        .snapshots();
  }


  static Stream<QuerySnapshot<OrderListModel>> getUserTestOrderList(
      String countryId, String cityId) {
    return getAdminOrdersTestCollections(countryId, cityId)
        .where("userId", isEqualTo: SharedData.user!.id)
        .orderBy("dayOfOrder", descending: true)
        .snapshots();
  }

  static Future<void> deleteOrderProduct(
      String orderId, String countryId, String cityId) {
    var taskDoc = getAdminOrdersTestCollections(countryId, cityId).doc(orderId);
    return taskDoc.delete();
  }

  static Stream<QuerySnapshot<OrderListModel>> getUserTestOrderListBetweenDays(
      String countryId,
      String cityId,
      DateTime firstDateTime,
      DateTime secondDateTime) {
    return getAdminOrdersTestCollections(countryId, cityId)
        .where("dateTime",
            isGreaterThanOrEqualTo:
                firstDateTime.extractDateOnly().millisecondsSinceEpoch)
        .where("dateTime",
            isLessThanOrEqualTo:
                secondDateTime.extractDateOnly().millisecondsSinceEpoch)
        .snapshots();
  }

  static Stream<QuerySnapshot<OrderListModel>> getAdminProductOrderList(
      String countryId,
      String cityId,
      DateTime dateTime,
      ProductModel orderListModel) {
    return getAdminOrdersTestCollections(countryId, cityId)
        .where('dateTime',
            isEqualTo: dateTime.extractDateOnly().millisecondsSinceEpoch)
        .where('title', isEqualTo: orderListModel.arabicName)
        .snapshots();
  }

  /// Adds
  static CollectionReference<AddsModel> getAddsCollections(
      String countryId, String cityId) {
    return FirebaseFirestore.instance
        .collection(CountriesModel.collectionName)
        .doc(countryId)
        .collection(CitiesModel.collectionName)
        .doc(cityId)
        .collection(AddsModel.collectionName)
        .withConverter<AddsModel>(
            fromFirestore: (doc, _) => AddsModel.fromFireStore(doc.data()!),
            toFirestore: (cat, options) => cat.toFireStore());
  }

  static Future<void> createAdds(
      AddsModel adds, String countryId, String cityId) {
    var docRef = getAddsCollections(countryId, cityId).doc();
    adds.id = docRef.id;
    return docRef.set(adds);
  }

  static Future<List<AddsModel>> loadAdds(
      String countryId, String cityId) async {
    var querySnapshot = await getAddsCollections(countryId, cityId).get();
    var lRoom = querySnapshot.docs
        .map((queryDocSnapshot) => queryDocSnapshot.data())
        .toList();
    return lRoom;
  }

  static Stream<QuerySnapshot<AddsModel>> getAdds(
      String countryId, String cityId) {
    return getAddsCollections(countryId, cityId).snapshots();
  }

  static Future<void> deleteAdds(
      String countryId, String cityId, String addsId) {
    var taskDoc = getAddsCollections(countryId, cityId).doc(addsId);
    return taskDoc.delete();
  }

  static Future<void> deleteadds(
      String countryId, String cityId, Categories adds) {
    var taskDoc = getCategoriesCollections(countryId, cityId).doc(adds.id);
    return taskDoc.delete();
  }
}
