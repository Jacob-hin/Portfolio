/*
* A single inventory item with unique sku, name, and quantity
* Current implementation immutable - all fields are final
*
* */
class Item {
  final int sku, quantity;
  final String name;

  // all fields are required with no defaults
  Item({required this.sku, required this.name, required this.quantity});
}
