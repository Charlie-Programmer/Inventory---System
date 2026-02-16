import 'dart:io';
void sellProdcut(Map<String, Map<String, dynamic>> inventory) {
  print('Product name: ');
  final name = stdin.readLineSync() ?? '';

  print('Quantity to sell: ');
  final quantity = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if (inventory.containsKey(name)) {
    final product = inventory[name]!;
    if (quantity > 0 && quantity <= product['quantity']) {
      product['quantity'] -= quantity;
      print('Sold $quantity of $name. Remaining: ${product['quantity']}');
    } else {
      print('Invalid quantity. Available: ${product['quantity']}');
    }
  } else {
    print('Product not found in inventory.');
  }
}