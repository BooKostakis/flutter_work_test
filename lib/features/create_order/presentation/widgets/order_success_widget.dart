import 'package:flutter/material.dart';
import 'package:flutter_work_test/features/create_order/domain/entities/order.dart';
import 'package:flutter_work_test/theme/shared/app_colors.dart';
import 'package:flutter_work_test/theme/shared/dimensions.dart';

class OrderSuccessWidget extends StatelessWidget {
  final Order order;
  final VoidCallback onCreateAnother;

  const OrderSuccessWidget({super.key, required this.order, required this.onCreateAnother});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.check_circle_outline,
          color: AppColors.secondaryGreen,
          size: Dimensions.xxLarge,
        ),
        SizedBox(height: Dimensions.small),
        Text('Заказ успешно создан!', style: Theme.of(context).textTheme.titleMedium),
        SizedBox(height: Dimensions.medium),
        Container(
          padding: EdgeInsets.all(Dimensions.medium),
          decoration: BoxDecoration(
            color: AppColors.secondaryGreen.withAlpha(20),
            borderRadius: BorderRadius.circular(Dimensions.small),
            border: Border.all(color: AppColors.primaryGreen),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.bodyMedium,
                  children: [
                    const TextSpan(
                      text: 'Номер заказа: ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: order.orderId.toString()),
                  ],
                ),
              ),
              const SizedBox(height: Dimensions.small),

              RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.bodyMedium,
                  children: [
                    const TextSpan(
                      text: 'Статус: ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: order.status),
                  ],
                ),
              ),
              const SizedBox(height: Dimensions.small),

              if (order.paymentUrl != null)
                RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: [
                      const TextSpan(
                        text: 'Ссылка на оплату: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(
                        text: order.paymentUrl,
                        style: TextStyle(
                          color: AppColors.secondaryRed,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
