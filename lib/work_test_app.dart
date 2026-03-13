import 'package:flutter/material.dart';
import 'package:flutter_work_test/features/create_order/presentation/widgets/create_order_page.dart';
import 'package:flutter_work_test/theme/app_theme.dart';
import 'package:flutter_work_test/theme/shared/dimensions.dart';

class WorkTestApp extends StatelessWidget {
  const WorkTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      title: 'Flutter Work Test',
      home: Scaffold(
        appBar: AppBar(title: Text('Тестовое задание')),
        body: SafeArea(
          child: Padding(padding: const EdgeInsets.all(Dimensions.large), child: CreateOrderPage()),
        ),
      ),
    );
  }
}
