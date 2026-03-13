import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_work_test/core/di/injection_container.dart';
import 'package:flutter_work_test/features/create_order/presentation/bloc/order_cubit.dart';
import 'package:flutter_work_test/features/create_order/presentation/widgets/order_error_widget.dart';
import 'package:flutter_work_test/features/create_order/presentation/widgets/order_success_widget.dart';
import 'package:flutter_work_test/theme/shared/app_colors.dart';
import 'package:flutter_work_test/theme/shared/app_gradients.dart';
import 'package:flutter_work_test/theme/shared/dimensions.dart';
import 'package:flutter_work_test/theme/widgets/inactive_button.dart';
import 'package:flutter_work_test/theme/widgets/primary_button.dart';

class CreateOrderPage extends StatefulWidget {
  const CreateOrderPage({super.key});

  @override
  State<CreateOrderPage> createState() => _CreateOrderPageState();
}

class _CreateOrderPageState extends State<CreateOrderPage> {
  final int userId = 1;
  final int serviceId = 2;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<OrderCubit>(),
      child: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: Center(
                  child: state.status == OrderStatus.loading
                      ? const CircularProgressIndicator(color: AppColors.primaryDarkBlue)
                      : state.status == OrderStatus.error
                      ? OrderErrorWidget(
                          message: state.errorMessage ?? 'Ошибка',
                          onRetry: () => _submitOrder(context),
                        )
                      : state.status == OrderStatus.success && state.order != null
                      ? OrderSuccessWidget(
                          order: state.order!,
                          onCreateAnother: () => _submitOrder(context),
                        )
                      : const SizedBox.shrink(),
                ),
              ),

              const SizedBox(height: Dimensions.medium),
              state.status == OrderStatus.loading
                  ? InactiveButton(label: 'Создание заказа...')
                  : PrimaryButton(
                      gradient: AppGradients.mainGradient,
                      onPressed: () => _submitOrder(context),
                      label: state.status == OrderStatus.error
                          ? 'Попробовать снова'
                          : state.status == OrderStatus.success
                          ? 'Создать еще один заказ'
                          : 'Создать заказ',
                    ),
            ],
          );
        },
      ),
    );
  }

  void _submitOrder(BuildContext context) {
    context.read<OrderCubit>().submitOrder(userId, serviceId);
  }
}
