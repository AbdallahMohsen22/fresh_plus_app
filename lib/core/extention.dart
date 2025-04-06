extension StringExtension on String? {
  bool isNullOrEmpty() => this == null || this == "";
  
}

extension ListExtension<T> on List<T>? {
  bool isNullOrEmpty() => this == null || this!.isEmpty;
}

extension numberExtension on num {
  bool get isInteger => (this % 1) == 0;
  bool get isDecimal => (this % 1) != 0;
}


bool isLoggedInUser = false;
class ConstantsText {
  static const String userId = "userId";
}