import 'package:flutter/material.dart';

abstract class IGridSerializable {
  DataRow toRow(int rowIndex);
  List<DataColumn> getColumns();
}