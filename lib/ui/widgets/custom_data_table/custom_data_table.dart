import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/ui/widgets/bidirectional_scroll_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_data_table/i_grid_serializable.dart';

class CustomDataTable<TData extends IGridSerializable> extends StatefulWidget {
  final List<TData> data;
  final void Function()? onScrollReachedAtEnd;

  const CustomDataTable({
    super.key,
    required this.data,
    this.onScrollReachedAtEnd,
  });

  @override
  State<CustomDataTable<TData>> createState() => _CustomDataTableState<TData>();
}

class _CustomDataTableState<TData extends IGridSerializable>
    extends State<CustomDataTable<TData>> {
  final ScrollController _verticalScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _verticalScrollController.addListener(_horizontalScrollListener);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) {
      return DataTable(columns: [DataColumn(label: Text(""))], rows: []);
    }

    return LayoutBuilder(
      builder:
          (context, constraints) => BidirectionalScrollWidget(
            verticalScrollController: _verticalScrollController,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.minWidth),
              child: DataTable(
                showCheckboxColumn: false,
                headingTextStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                columns: _createColumns(),
                rows: _createRows(),
              ),
            ),
          ),
    );
  }

  void _horizontalScrollListener() {
    double position = _verticalScrollController.position.pixels;
    if (position >= _verticalScrollController.position.maxScrollExtent) {
      if (widget.onScrollReachedAtEnd != null) {
        widget.onScrollReachedAtEnd!();
      }
    }
  }

  List<DataColumn> _createColumns() {
    if (widget.data.isEmpty) return [DataColumn(label: Text(""))];
    return widget.data[0].getColumns();
  }

  List<DataRow> _createRows() {
    return List<DataRow>.generate(widget.data.length, (rowIndex) {
      return widget.data[rowIndex].toRow(rowIndex);
    });
  }
}
