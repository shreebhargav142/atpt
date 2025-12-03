import 'order_item.dart';

class OrderModel {
  final String id;
  final String address;
  final String deliveryDate; // e.g. "04/10/2025, 15:00"
  final String status; // "Pending" or "Delivered"
  final String paymentStatus; // e.g. "Payment successfully"
  final List<OrderItem> items;
  final double totalAmount;

  OrderModel({
    required this.id,
    required this.address,
    required this.deliveryDate,
    required this.status,
    required this.paymentStatus,
    required this.items,
    required this.totalAmount,
  });
}