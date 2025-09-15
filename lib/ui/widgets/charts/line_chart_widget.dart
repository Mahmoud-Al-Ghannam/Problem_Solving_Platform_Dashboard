import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class LineChartWidget extends StatelessWidget {

  const LineChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: SfCartesianChart(
        primaryXAxis: CategoryAxis(
          title: AxisTitle(text: "XXX"),
        ),
        primaryYAxis: NumericAxis(
          // opposedPosition: true,
          title: AxisTitle(text: "YYY"),
          rangePadding: ChartRangePadding.round,
        ),
        title: ChartTitle(text: "This is title"),
        legend: Legend(
          title: LegendTitle(text: "This is title from legend"),
          height: '20%',
          isVisible: true,
        ),


        zoomPanBehavior: ZoomPanBehavior(
          enablePinching: true,
          enablePanning: true,
          enableDoubleTapZooming: true,
          enableMouseWheelZooming: true,
        ),



        series: <CartesianSeries<SalesData, String>>[
          LineSeries<SalesData, String>(
            name: "First Series",
            // Bind data source
            dataSource: <SalesData>[
              SalesData('Jan', 40),
              SalesData('Feb', 32),
              SalesData('Mar', 200),
              SalesData('Apr', 32),
              SalesData('May', 40),
            ],
            xValueMapper: (SalesData sales, _) => sales.month,
            yValueMapper: (SalesData sales, _) => sales.sales,

            markerSettings: MarkerSettings(
              isVisible: true,
              shape: DataMarkerType.circle,
              borderWidth: 2,
              borderColor: Colors.green,
              color:Colors.red
            ),

            dataLabelSettings: DataLabelSettings(
              isVisible: true,
              textStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          LineSeries<SalesData, String>(

            name: "Second Series",
            // Bind data source
            dataSource: <SalesData>[
              SalesData('Jan', 40),
              SalesData('Feb', 64),
              SalesData('Mar', 250),
              SalesData('Apr', 64),
              SalesData('May', 40),
            ],
            xValueMapper: (SalesData sales, _) => sales.month,
            yValueMapper: (SalesData sales, _) => sales.sales,
            dataLabelSettings: DataLabelSettings(
              isVisible: true,
              textStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class SalesData {
  SalesData(this.month, this.sales);

  final String month;
  final double sales;
}
