import 'dart:io';
void addProduct(Map<String, Map<String, dynamic>> inventory) {
  print('Product name: ');
  final name = stdin.readLineSync() ?? '';

  print('Price: ');
  final price = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

  print('Quantity: ');
  final quantity = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if (name.isNotEmpty && price > 0 && quantity > 0) {
    inventory[name] = {'price': price, 'quantity': quantity};
    print('Product added successfully!');
  } else {
    print('Invalid input. Product not added.');
  }
}