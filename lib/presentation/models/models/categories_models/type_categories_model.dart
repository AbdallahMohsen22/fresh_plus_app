class ProductCategoriesType {
  String id;
  String name;
  String imageName;

  ProductCategoriesType({
    required this.id,
    required this.name,
    required this.imageName,
  });

  static List<ProductCategoriesType> getRoomCategories() {
    return [
      ProductCategoriesType(
          id: 'fruitsCat', name: 'فاكهه', imageName: 'fruitsCat.png'),
      ProductCategoriesType(
          id: 'vegetablesCat', name: 'خضراوات', imageName: 'vegetablesCat.png'),
      ProductCategoriesType(
          id: 'balah', name: 'تمور وعسل', imageName: 'balah.png'),
      ProductCategoriesType(
          id: 'bharat', name: 'بهارات', imageName: 'bharat.png'),
      ProductCategoriesType(
          id: 'mksrat', name: 'مكسرات', imageName: 'mksrat.png'),
      ProductCategoriesType(
          id: 'organic', name: 'منتجات عضويه', imageName: 'organic.png'),
    ];
  }

  static ProductCategoriesType getCategoryById(String id) {
    switch (id) {
      case 'fruitsCat':
        {
          ProductCategoriesType(
              id: 'fruitsCat', name: 'فاكهه', imageName: 'fruitsCat.png');
        }
      case 'vegetablesCat':
        {
          return ProductCategoriesType(
              id: 'vegetablesCat',
              name: 'خضراوات',
              imageName: 'vegetablesCat.png');
        }
  

      case 'balah':
        {
          return ProductCategoriesType(
              id: 'balah', name: 'تمور وعسل', imageName: 'balah.png');
        }

      case 'bharat':
        {
          return ProductCategoriesType(
              id: 'bharat', name: 'بهارات', imageName: 'bharat.png');
        }

      case 'mksrat':
        {
          return ProductCategoriesType(
              id: 'mksrat', name: 'مكسرات', imageName: 'mksrat.png');
        }
      case 'organic':
        {
          return ProductCategoriesType(
              id: 'organic', name: 'منتجات عضويه', imageName: 'organic.png');
        }
    }
    return ProductCategoriesType(
        id: 'fruitsCat', name: 'فاكهه', imageName: 'fruitsCat.png');
  }
}
