import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_card.dart';
import 'package:problem_solving_dashboard/ui/widgets/test_cases/test_case_card_widget.dart';
import 'package:problem_solving_dashboard/view_models/test_case/get_all_test_cases_view_model.dart';
import 'package:provider/provider.dart';

import '../custom_error_widget.dart';
import '../custom_progress_indicator.dart';

class TestCasesListWidget extends StatefulWidget {
  final int problemID;

  const TestCasesListWidget({super.key, required this.problemID});

  @override
  State<TestCasesListWidget> createState() => _TestCasesListWidgetState();
}

class _TestCasesListWidgetState extends State<TestCasesListWidget> {
  late GetAllTestCasesViewModel readGetAllTestCasesViewModel,
      watchGetAllTestCasesViewModel;

  @override
  void initState() {
    super.initState();
    readGetAllTestCasesViewModel = context.read<GetAllTestCasesViewModel>();
    readGetAllTestCasesViewModel.getAllTestCases(problemID: widget.problemID);
  }

  @override
  Widget build(BuildContext context) {
    watchGetAllTestCasesViewModel = context.watch<GetAllTestCasesViewModel>();

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildRefreshButtons(),
          Expanded(
            child: CustomCard(
              title: "Test Cases",
              child: watchGetAllTestCasesViewModel.state.isLoading
                  ? Center(
                      child: CustomProgressIndicator(
                        text: "Loading test cases ...",
                      ),
                    )
                  : watchGetAllTestCasesViewModel.state.error != null
                      ? CustomErrorWidget(
                          title: "Failed load test cases",
                          content: watchGetAllTestCasesViewModel.state.error
                              .toString(),
                          onRetryTap: () {
                            watchGetAllTestCasesViewModel.getAllTestCases(
                                withOldFilter: true,
                                problemID: widget.problemID);
                          },
                        )
                      : Expanded(
                          child: ListView.builder(
                            itemCount: watchGetAllTestCasesViewModel
                                .state.testCases.length,
                            itemBuilder: (context, index) {
                              return TestCaseCardWidget(
                                  testCase: watchGetAllTestCasesViewModel
                                      .state.testCases[index]);
                            },
                          ),
                        ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRefreshButtons() {
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        IconButton(
          onPressed: _onRefreshPressed,
          icon: IntrinsicWidth(
            child: Row(
              children: [
                Text("Refresh"),
                SizedBox(width: 8),
                Icon(Icons.refresh),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _onRefreshPressed() {
    readGetAllTestCasesViewModel.reset();
    readGetAllTestCasesViewModel.getAllTestCases(problemID: widget.problemID);
  }
}
