class CheckoutRequest {
  final List<OrderItem> orderItems;
  final double subtotal;
  final double taxAmount;
  final double totalAmount;
  final double taxRate;
  final String currency;
  final String orderDate;
  final String paymentStatus;
  final String orderStatus;

  CheckoutRequest({
    required this.orderItems,
    required this.subtotal,
    required this.taxAmount,
    required this.totalAmount,
    this.taxRate = 0.18,
    this.currency = 'INR',
    required this.orderDate,
    this.paymentStatus = 'pending',
    this.orderStatus = 'confirmed',
  });

  Map<String, dynamic> toJson() {
    return {
      'order_items': orderItems.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'tax_amount': taxAmount,
      'total_amount': totalAmount,
      'tax_rate': taxRate,
      'currency': currency,
      'order_date': orderDate,
      'payment_status': paymentStatus,
      'order_status': orderStatus,
    };
  }
}

class OrderItem {
  final int product;
  final String productName;
  final int quantity;
  final double unitPrice;
  final double totalPrice;
  final String imageUrl;

  OrderItem({
    required this.product,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    required this.imageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'product': product,
      'product_name': productName,
      'quantity': quantity,
      'unit_price': unitPrice,
      'total_price': totalPrice,
      'image_url': imageUrl,
    };
  }
}

class SalesOrderResponse {
  final int id;
  final String orderNumber;
  final String status;
  final double totalAmount;
  final DateTime orderDate;

  SalesOrderResponse({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.totalAmount,
    required this.orderDate,
  });

  factory SalesOrderResponse.fromJson(Map<String, dynamic> json) {
    return SalesOrderResponse(
      id: json['id'] ?? 0,
      orderNumber: json['order_number'] ?? '',
      status: json['status'] ?? '',
      totalAmount: (json['total_amount'] ?? 0.0).toDouble(),
      orderDate: DateTime.parse(json['order_date'] ?? DateTime.now().toIso8601String()),
    );
  }
}