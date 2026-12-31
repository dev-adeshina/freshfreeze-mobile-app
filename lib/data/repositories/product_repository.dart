import 'package:freshfreeze/data/models/product.dart';

/// Local shared product data source. No backend, API, database, or remote
/// service is used.
///
/// Products currently have no approved variation/pack-size configurations, so
/// [Product.variations] is left empty. Approved configurations can be added
/// per product without changing identifiers, pricing, or catalogue navigation.
class ProductRepository {
  const ProductRepository._();

  static const List<Product> products = <Product>[
    Product(
      id: 'frozen-beef',
      name: 'Frozen Beef',
      detail: 'Premium Cut • 1kg Pack',
      category: 'Beef',
      price: '₦8,500/kg',
      available: true,
    ),
    Product(
      id: 'chicken-laps',
      name: 'Chicken Laps',
      detail: 'Whole • Frozen • 1kg',
      category: 'Chicken',
      price: '₦4,800/kg',
      available: true,
    ),
    Product(
      id: 'turkey-wings',
      name: 'Turkey Wings',
      detail: 'Frozen • 1kg Pack',
      category: 'Turkey',
      price: '₦5,200/kg',
      available: true,
    ),
    Product(
      id: 'frozen-fish',
      name: 'Frozen Fish',
      detail: 'Mackerel • Whole • 1kg',
      category: 'Fish',
      price: '₦6,500/kg',
      available: true,
    ),
    Product(
      id: 'frozen-shrimp',
      name: 'Frozen Shrimp',
      detail: 'Peeled • 500g',
      category: 'Seafood',
      price: '₦9,800',
      available: false,
    ),
    Product(
      id: 'mixed-vegetables',
      name: 'Mixed Vegetables',
      detail: '500g Pack',
      category: 'Packs',
      price: '₦2,500',
      available: true,
    ),
  ];

  static Product? findById(String id) {
    for (final product in products) {
      if (product.id == id) {
        return product;
      }
    }
    return null;
  }
}
