import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/tab_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/tab_item_widget.dart';

class CustomVerticalTabControllerWidget extends StatefulWidget {
  int tabIndexSelected = 0;
  final List<TabModel> tabs;

  CustomVerticalTabControllerWidget({super.key, required this.tabs});

  @override
  State<CustomVerticalTabControllerWidget> createState() =>
      _CustomVerticalTabControllerWidgetState();
}

class _CustomVerticalTabControllerWidgetState
    extends State<CustomVerticalTabControllerWidget> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Container(
            width: 150,
            color: Colors.grey.shade100,
            child: ListView.builder(
              itemCount: widget.tabs.length,
              itemBuilder: (context, index) {
                return TabItemWidget(
                  text: widget.tabs[index].tabText,
                  textStyle: (widget.tabIndexSelected == index ? TextStyle(color: Colors.blue.shade600) : null),
                  onPressed: () {
                    setState(() {
                      widget.tabIndexSelected = index;
                    });
                  },
                );
              },
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              child: widget.tabs[widget.tabIndexSelected].tabContent,
              ),
            ),// Content of tab
        ],
      ),
    );
  }
}
