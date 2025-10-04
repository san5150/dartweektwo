void main() {
  // List of item prices in the cart
  List<double> cartItems = [5.0, 15.0, 20.0, 8.0, 12.0];

  print("Original Cart Items: $cartItems");

  // Anonymous function: filter out items below $10
  cartItems = cartItems.where((item) => item >= 10).toList();
  print("Filtered Cart Items (>= \$10): $cartItems");

  // Higher-Order Function: apply a 10% discount
  List<double> discountedItems = applyDiscount(cartItems, (price) => price * 0.9);
  print("Discounted Items (10% off): $discountedItems");

  // Calculate total price with optional tax (8%)
  double totalWithTax = calculateTotal(discountedItems, tax: 0.08);
  print("Total with Tax: \$${totalWithTax.toStringAsFixed(2)}");

  // Recursive Function: factorial discount based on number of items
  double factorialDiscountPercent = calculateFactorialDiscount(discountedItems.length);
  double finalPrice = totalWithTax * (1 - factorialDiscountPercent / 100);
  print(
      "Final Price after Factorial Discount (${factorialDiscountPercent.toStringAsFixed(2)}%): \$${finalPrice.toStringAsFixed(2)}");
}

// Standard Function: calculate total with optional tax
double calculateTotal(List<double> prices, {double tax = 0.0}) {
  double subtotal = prices.reduce((sum, price) => sum + price);
  return subtotal * (1 + tax);
}

// Higher-Order Function: apply discount function to all items
List<double> applyDiscount(List<double> prices, double Function(double) discountFunc) {
  return prices.map(discountFunc).toList();
}

// Recursive Function: calculate factorial-based discount
double calculateFactorialDiscount(int n) {
  if (n <= 1) return 1.0; // Base discount of 1%
  return n * calculateFactorialDiscount(n - 1);
}
