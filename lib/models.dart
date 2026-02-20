enum OrderStatus { pending, confirmed, delivered }

class OrderItem {
  final String productId;
  final int quantity;
  final double price;

  OrderItem({required this.productId, required this.quantity, required this.price});
  double get subtotal => price * quantity;
}

class Order {
  final String id;
  final List<OrderItem> items;
  OrderStatus status;

  Order({required this.id, List<OrderItem>? items})
      : items = items ?? [], status = OrderStatus.pending;

  void addItem(OrderItem item) => items.add(item);
  double calculateTotal() => items.fold(0, (sum, item) => sum + item.subtotal);
}
