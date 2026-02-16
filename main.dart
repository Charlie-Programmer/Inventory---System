import 'dart:io';
import 'addProduct.dart';
import 'sellProduct.dart';
import 'displayProduct.dart';


void main(){
final inventory = <String, Map<String, dynamic>>{};

while (true) {
  print('----------------------------------');
  print('          Inventory System        ');
  print('----------------------------------');
  print("1. Add products");
  print("2. View products");
  print("3. Sell products");
  print("4. Exit");
  print("Enter choice (1-4):"); 
  final choice = stdin.readLineSync();

  switch (choice) {
    case '1':
      addProduct(inventory);
      break;
    case '2':
      displayProducts(inventory);
      break;
    case '3':
      sellProdcut(inventory);
      break;
    case '4':
      print('Exiting...');
      exit(0);
    default:
      print('Invalid option. Try again.');
  } 
 }  
}