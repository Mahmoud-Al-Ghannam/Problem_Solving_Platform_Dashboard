import 'dart:math';

import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/ui/widgets/bidirectional_scroll_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class PieChartWidget extends StatelessWidget {
  List<PieDataItem> data;
  final bool dataLabelVisible, legendVisible;
  final String radius;

  PieChartWidget({
    super.key,
    required this.data,
    this.dataLabelVisible = false,
    this.legendVisible = true,
    this.radius = "80%",
  }) {
    data =
        data
            .map(
              (e) => PieDataItem(
                x: e.x,
                y: e.y,
                color:
                    e.color ??
                    Color(0x333333 + (Random().nextDouble() * 0xCCCCCC).toInt()).withAlpha(255),
              ),
            )
            .toList();
    data.sort((a, b) => b.y.compareTo(a.y));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 60,
            child: SfCircularChart(
              tooltipBehavior: TooltipBehavior(enable: true),
              margin: EdgeInsets.only(right: 16),
              series: <PieSeries<PieDataItem, String>>[
                PieSeries<PieDataItem, String>(
                  dataSource: data,
                  xValueMapper: (PieDataItem data, _) => data.x,
                  yValueMapper: (PieDataItem data, _) => data.y,
                  pointColorMapper:
                      (PieDataItem data, _) => data.color ?? Colors.blue,
                  radius: radius,
                  dataLabelSettings: DataLabelSettings(
                    isVisible: dataLabelVisible,
                    textStyle: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          if (legendVisible)
            Expanded(
              flex: 40,
              child: SizedBox(
                height: 300,
                child: BidirectionalScrollWidget(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: data.map((item) => _buildLegendItem(item)).toList(),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(PieDataItem data) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: data.color ?? Colors.blue,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 8),
          Text(
            data.x,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          SizedBox(width: 8),
          Text(
            data.y.toString(),
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class PieDataItem {
  final String x;
  final int y;
  final Color? color;

  const PieDataItem({required this.x, required this.y, this.color});
}
