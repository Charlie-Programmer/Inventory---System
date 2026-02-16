void displayProducts(Map<String, Map<String, dynamic>> inventory) {
  if (inventory.isEmpty) {
    print('No products in inventory.');
    return;
  }

  print('\n--- Products ---');
  inventory.forEach((name, details) {
    print('$name - Price: \₱${details['price']}, Quantity: ${details['quantity']}');
  });
}