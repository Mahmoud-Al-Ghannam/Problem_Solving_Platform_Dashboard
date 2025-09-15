import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/tab_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/tab_item_widget.dart';

class CustomHorizontalTabControllerWidget extends StatefulWidget {
  int tabIndexSelected = 0;
  EdgeInsetsGeometry? contentPadding;
  final List<TabModel> tabs;

  CustomHorizontalTabControllerWidget({
    super.key,
    required this.tabs,
    this.contentPadding,
  });

  @override
  State<CustomHorizontalTabControllerWidget> createState() =>
      _CustomHorizontalTabControllerWidgetState();
}

class _CustomHorizontalTabControllerWidgetState
    extends State<CustomHorizontalTabControllerWidget> {
  int tabIndexSelected = 0;

  @override
  void initState() {
    super.initState();
    tabIndexSelected = widget.tabIndexSelected;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          color: Colors.grey.shade100,
          child: Center(
            child: IntrinsicWidth(
              child: Row(
                children: List<Widget>.generate(widget.tabs.length, (index) {
                  return TabItemWidget(
                    text: widget.tabs[index].tabText,
                    textStyle: (tabIndexSelected == index ? TextStyle(color: Colors.blue.shade600) : null),
                    onPressed: () {
                      setState(() {
                        tabIndexSelected = index;
                      });
                    },
                  );
                }),
              ),
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: widget.contentPadding,
            color: Colors.white,
            child: widget.tabs[tabIndexSelected].tabContent,
          ),
        ), // Content of tab
      ],
    );
  }
}
