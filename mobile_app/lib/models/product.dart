class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String imageUrl;
  final double taxRate;
  final double taxAmount;
  final double priceWithTax;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.imageUrl = 'https://via.placeholder.com/150',
    required this.taxRate,
    required this.taxAmount,
    required this.priceWithTax,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      category: json['category'],
      imageUrl: json['imageUrl'] ?? 'https://via.placeholder.com/150',
      taxRate: json['tax_rate'].toDouble(),
      taxAmount: json['tax_amount'].toDouble(),
      priceWithTax: json['price_with_tax'].toDouble(),
    );
  }
}
