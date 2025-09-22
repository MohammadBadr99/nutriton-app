class FoodItem {
  final String foodName;
  final int calories;
  final String imageUrl;
  int quantity;

  FoodItem({
    required this.foodName,
    required this.calories,
    required this.imageUrl,
    this.quantity = 0,
  });

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      foodName: json['food_name'],
      calories: json['calories'],
      imageUrl: json['image_url'],
      quantity: 0,
    );
  }

  get price => null;
}
