import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/testing/test_widget.dart';

class TestView extends StatelessWidget {
  static String id = "TestView";
  const TestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: CircularProgressIndicator());
  }
}
