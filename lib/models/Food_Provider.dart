import 'package:flutter/material.dart';
import 'package:nutrition/models/SelectedItemsModel.dart';

class FoodProvider with ChangeNotifier {
  List<SelectedItems> _selectedItems = [];
  double _totalPrice = 0;
  double _selectedCalories = 0;
  double _dailyCalories = 2000;

  List<SelectedItems> get selectedItems => _selectedItems;
  double get totalPrice => _totalPrice;
  double get selectedCalories => _selectedCalories;
  double get dailyCalories => _dailyCalories;

  void setDailyCalories(double calories) {
    _dailyCalories = calories;
    notifyListeners();
  }

  void addItem(SelectedItems item) {
    _selectedItems.add(item);
    _totalPrice += 20;
    _selectedCalories += item.getCalories()!;
    notifyListeners();
  }

  void updateItemQuantity(int index, int change) {
    if (index < 0 || index >= _selectedItems.length) return;

    final item = _selectedItems[index];
    final newQuantity = item.quantity + change; // Use direct field access

    if (newQuantity < 1) {
      // Remove item if quantity goes to 0
      _totalPrice -= 20 * item.quantity;
      _selectedCalories -= item.getCalories()! * item.quantity;
      _selectedItems.removeAt(index);
    } else {
      _totalPrice += 20 * change;
      _selectedCalories += item.getCalories()! * change;
      item.quantity = newQuantity; // Update the quantity directly
    }
    notifyListeners();
  }

  void clear() {
    _selectedItems.clear();
    _totalPrice = 0;
    _selectedCalories = 0;
    notifyListeners();
  }
}
