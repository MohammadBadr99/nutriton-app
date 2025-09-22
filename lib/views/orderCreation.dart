import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:nutrition/models/Food_Provider.dart';
import 'package:nutrition/models/JsonModel.dart';
import 'package:nutrition/models/SelectedItemsModel.dart';
import 'package:provider/provider.dart';

Future<Map<String, List<FoodItem>>> loadFoodItems() async {
  final categories = {
    'Vegetables': 'Vegs',
    'Proteins': 'Meats',
    'Carbohydrates': 'Carbs',
  };

  Map<String, List<FoodItem>> result = {};

  for (var entry in categories.entries) {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/Jsons/${entry.value}.json',
      );
      final jsonData = json.decode(jsonString) as List;
      result[entry.key] = jsonData
          .map((item) => FoodItem.fromJson(item)..quantity = 0)
          .toList();
    } catch (e) {
      debugPrint('Error loading ${entry.value}.json: $e');
      result[entry.key] = [];
    }
  }

  return result;
}

class OrderCreation extends StatefulWidget {
  const OrderCreation({Key? key}) : super(key: key);

  @override
  State<OrderCreation> createState() => _OrderCreationState();
}

class _OrderCreationState extends State<OrderCreation> {
  Future<Map<String, List<FoodItem>>>? foodItemsFuture;

  @override
  void initState() {
    super.initState();
    foodItemsFuture = loadFoodItems();
  }

  Widget _buildQuantitySelector(FoodItem item, FoodProvider foodProvider) {
    return AnimatedSwitcher(
      duration: Duration(milliseconds: 200),
      child: item.quantity > 0
          ? Container(
              width: 200,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.deepOrange,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    flex: 1,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(Icons.remove, size: 14, color: Colors.white),
                      onPressed: () {
                        setState(() => item.quantity--);
                        final selectedItem = foodProvider.selectedItems
                            .firstWhere(
                              (i) => i.getFooName() == item.foodName,
                              orElse: () => SelectedItems(),
                            );
                        if (selectedItem.getFooName() != null) {
                          foodProvider.updateItemQuantity(
                            foodProvider.selectedItems.indexOf(selectedItem),
                            -1,
                          );
                        }
                      },
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      alignment: Alignment.center,
                      child: Text(
                        '${item.quantity}',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(Icons.add, size: 14, color: Colors.white),
                      onPressed: () {
                        setState(() => item.quantity++);
                        final selectedItem = foodProvider.selectedItems
                            .firstWhere(
                              (i) => i.getFooName() == item.foodName,
                              orElse: () => SelectedItems(),
                            );
                        if (selectedItem.getFooName() != null) {
                          foodProvider.updateItemQuantity(
                            foodProvider.selectedItems.indexOf(selectedItem),
                            1,
                          );
                        } else {
                          final newItem = SelectedItems()
                            ..setQuantity(1)
                            ..setFoodName(item.foodName)
                            ..setImageUrl(item.imageUrl)
                            ..setCalories(item.calories);
                          foodProvider.addItem(newItem);
                        }
                      },
                    ),
                  ),
                ],
              ),
            )
          : ElevatedButton(
              onPressed: () {
                setState(() => item.quantity = 1);
                final newItem = SelectedItems()
                  ..setQuantity(1)
                  ..setFoodName(item.foodName)
                  ..setImageUrl(item.imageUrl)
                  ..setCalories(item.calories);
                foodProvider.addItem(newItem);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.zero,
                minimumSize: Size(65, 32),
              ),
              child: Text('Add', style: Theme.of(context).textTheme.labelSmall),
            ),
    );
  }

  Widget _buildFoodItem(FoodItem item, FoodProvider foodProvider) {
    return Container(
      width: 183,
      height: 196,
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(left: 3, top: 5, right: 3),
            width: 163,
            height: 108,
            color: Colors.grey[300],
            child: Image.network(
              item.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.fastfood, size: 50),
            ),
          ),
          Divider(height: 10, color: Colors.transparent),
          SizedBox(
            width: 163,
            height: 22,
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      item.foodName,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "${item.calories} cal",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 10, color: Colors.transparent),
          SizedBox(
            width: 163,
            height: 32,
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "\$${item.price?.toStringAsFixed(2) ?? '20.00'}",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: _buildQuantitySelector(item, foodProvider),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection(
    String title,
    List<FoodItem> items,
    FoodProvider foodProvider,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(height: 30, color: Colors.transparent),
        Container(
          padding: EdgeInsets.only(left: 20),
          child: Text(title, style: Theme.of(context).textTheme.bodyLarge),
        ),
        Divider(height: 15, color: Colors.transparent),
        Container(
          padding: EdgeInsets.only(left: 10),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: items
                  .map((item) => _buildFoodItem(item, foodProvider))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCaloriesProgress(FoodProvider foodProvider) {
    final percentage =
        (foodProvider.selectedCalories / foodProvider.dailyCalories * 100)
            .clamp(0, 100);
    int dailyCal = foodProvider.dailyCalories.ceil();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        children: [
          LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(
              percentage > 100 ? Colors.red : Colors.green,
            ),
            minHeight: 10,
          ),
          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${percentage.toStringAsFixed(1)}% of daily calories',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              Text(
                '${foodProvider.selectedCalories.round()}/$dailyCal cal',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final foodProvider = Provider.of<FoodProvider>(context);
    final double data = ModalRoute.of(context)!.settings.arguments as double;
    foodProvider.setDailyCalories(data);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          color: Colors.black,
          icon: const Icon(Icons.arrow_back_ios),
          iconSize: 20,
        ),
        title: Text(
          "Create your Order",
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
      body: Container(
        color: Colors.grey[300],
        child: FutureBuilder<Map<String, List<FoodItem>>>(
          future: foodItemsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text("Error loading menu"));
            }

            final categories = snapshot.data ?? {};

            return Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      if (categories['Vegetables']?.isNotEmpty ?? false)
                        _buildCategorySection(
                          'Vegetables',
                          categories['Vegetables']!,
                          foodProvider,
                        ),
                      if (categories['Proteins']?.isNotEmpty ?? false)
                        _buildCategorySection(
                          'Proteins',
                          categories['Proteins']!,
                          foodProvider,
                        ),
                      if (categories['Carbohydrates']?.isNotEmpty ?? false)
                        _buildCategorySection(
                          'Carbohydrates',
                          categories['Carbohydrates']!,
                          foodProvider,
                        ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  color: Colors.white,
                  child: Column(
                    children: [
                      _buildCaloriesProgress(foodProvider),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Price',
                            style: Theme.of(context).textTheme.displayLarge,
                          ),
                          Text(
                            '\$${foodProvider.totalPrice.toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: foodProvider.selectedCalories > 0
                              ? () {
                                  Navigator.pushNamed(context, 'screen4');
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: foodProvider.selectedCalories > 0
                                ? Colors.deepOrange
                                : Colors.grey,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text('Place Order'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
