import 'package:flutter/material.dart';
import 'package:flutter_work_test/core/di/injection_container.dart';
import 'package:flutter_work_test/work_test_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init(useMock: true);
  runApp(const WorkTestApp());
}
