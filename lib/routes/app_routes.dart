import 'package:flutter/material.dart';
import '../column_widget.dart';
import '../row_widget.dart';

class AppRoutes {
  static const String column = '/column';
  static const String row = '/row';

  static Map<String, WidgetBuilder> routes = {
    column: (_) => const ColumnWidget(),
    row: (_) => const RowWidget(),
  };
}
