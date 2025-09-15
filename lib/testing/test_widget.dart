import 'package:flutter/material.dart';

class TestWidget extends StatefulWidget {
  TestWidget({super.key});

  @override
  State<TestWidget> createState() => _TestWidgetState();
}

class _TestWidgetState extends State<TestWidget> {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: ListView(children:  [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hello"),
        ),
      ]),

    );
  }

  Future<void> _handleRefresh() async {
    await Future.delayed(Duration(seconds: 2));
    setState(() {});
    return Future.value();
  }
}
