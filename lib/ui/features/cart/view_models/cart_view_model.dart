import 'package:flutter/foundation.dart';

enum CartLineType { product, package }

class CartLine {
  const CartLine({
    required this.id,
    required this.type,
    required this.name,
    required this.subtitle,
    required this.quantity,
    required this.unitPrice,
  });

  final String id;
  final CartLineType type;
  final String name;
  final String subtitle;
  final int quantity;
  final double unitPrice;

  CartLine copyWith({int? quantity}) => CartLine(
        id: id,
        type: type,
        name: name,
        subtitle: subtitle,
        quantity: quantity ?? this.quantity,
        unitPrice: unitPrice,
      );
}

class CartViewModel extends ChangeNotifier {
  final List<CartLine> _lines = <CartLine>[];

  List<CartLine> get lines => List<CartLine>.unmodifiable(_lines);

  int get itemCount => _lines.fold(0, (sum, l) => sum + l.quantity);

  double get subtotal => _lines.fold(0.0, (sum, l) => sum + l.unitPrice * l.quantity);

  void addLine(CartLine line) {
    final existing = _lines.indexWhere((l) => l.id == line.id && l.type == line.type);
    if (existing >= 0) {
      _lines[existing] = _lines[existing].copyWith(quantity: _lines[existing].quantity + line.quantity);
    } else {
      _lines.add(line);
    }
    notifyListeners();
  }

  void updateQuantity(String id, CartLineType type, int quantity) {
    final index = _lines.indexWhere((l) => l.id == id && l.type == type);
    if (index < 0) return;
    if (quantity <= 0) {
      _lines.removeAt(index);
    } else {
      _lines[index] = _lines[index].copyWith(quantity: quantity);
    }
    notifyListeners();
  }

  void removeLine(String id, CartLineType type) {
    _lines.removeWhere((l) => l.id == id && l.type == type);
    notifyListeners();
  }

  void clear() {
    _lines.clear();
    notifyListeners();
  }
}
