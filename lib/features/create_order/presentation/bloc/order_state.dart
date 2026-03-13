part of 'order_cubit.dart';

enum OrderStatus { initial, loading, success, error }

class OrderState {
  final OrderStatus status;
  final Order? order;
  final String? errorMessage;

  const OrderState({required this.status, this.order, this.errorMessage});

  OrderState copyWith({OrderStatus? status, Order? order, String? errorMessage}) {
    return OrderState(
      status: status ?? this.status,
      order: order ?? this.order,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
