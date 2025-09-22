class SelectedItems {
  String? _foodName;
  int? _calories;
  String? _imageUrl;
  int quantity = 0;

  void setFoodName(String f) {
    _foodName = f;
  }

  void setCalories(int c) {
    _calories = c;
  }

  void setImageUrl(String i) {
    _imageUrl = i;
  }

  void setQuantity(int q) {
    quantity += q;
  }

  String? getFooName() {
    return _foodName;
  }

  int? getCalories() {
    return _calories;
  }

  int? getQuantity() {
    return quantity;
  }

  String? getImageUrl() {
    return _imageUrl;
  }
}
