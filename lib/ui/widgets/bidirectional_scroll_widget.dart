import 'package:flutter/material.dart';

class BidirectionalScrollWidget extends StatelessWidget {
  ScrollController? verticalScrollController;
  ScrollController? horizontalScrollController;
  final Widget child;

  BidirectionalScrollWidget(
      {super.key, required this.child, this.verticalScrollController, this.horizontalScrollController}) {
    verticalScrollController ??= ScrollController();
    horizontalScrollController ??= ScrollController();
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thumbVisibility: true,
      trackVisibility: true,
      scrollbarOrientation: ScrollbarOrientation.bottom,
      controller: horizontalScrollController,
      child: SingleChildScrollView(
        controller: horizontalScrollController,
        scrollDirection: Axis.horizontal,
        child: Scrollbar(
          thumbVisibility: true,
          trackVisibility: true,
          controller: verticalScrollController,
          child: SingleChildScrollView(
            controller: verticalScrollController,
            scrollDirection: Axis.vertical,
            child: Expanded(child: child),
          ),
        ),
      ),
    );
  }
}
