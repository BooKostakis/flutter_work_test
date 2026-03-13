import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_work_test/core/exceptions/api_exception.dart';
import 'package:flutter_work_test/features/create_order/domain/entities/order.dart';
import 'package:flutter_work_test/features/create_order/domain/usecases/create_order_usecase.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  final CreateOrderUseCase createOrderUseCase;

  OrderCubit({required this.createOrderUseCase})
    : super(const OrderState(status: OrderStatus.initial));

  Future<void> submitOrder(int userId, int serviceId) async {
    emit(state.copyWith(status: OrderStatus.loading));
    try {
      final order = await createOrderUseCase(userId: userId, serviceId: serviceId);
      emit(state.copyWith(status: OrderStatus.success, order: order, errorMessage: null));
    } catch (e) {
      emit(
        state.copyWith(
          status: OrderStatus.error,
          errorMessage: e is ApiException ? e.message : e.toString(),
          order: null,
        ),
      );
    }
  }
}
