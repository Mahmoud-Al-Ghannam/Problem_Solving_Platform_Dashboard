import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/ui/widgets/test_cases/test_cases_list_widget.dart';
import 'package:problem_solving_dashboard/view_models/test_case/get_all_test_cases_view_model.dart';
import 'package:provider/provider.dart';

import '../custom_card.dart';
import '../filter_chip_groups_widget.dart';

class TestCasesListWithFilterWidget extends StatefulWidget {
  final int problemID;

  const TestCasesListWithFilterWidget({super.key, required this.problemID});

  @override
  State<TestCasesListWithFilterWidget> createState() =>
      _TestCasesListWithFilterWidgetState();
}

class _TestCasesListWithFilterWidgetState
    extends State<TestCasesListWithFilterWidget> {
  late GetAllTestCasesFilter filter;
  late GetAllTestCasesViewModel readGetAllTestCasesViewModel,
      watchGetAllTestCasesViewModel;

  @override
  void initState() {
    super.initState();
    filter = GetAllTestCasesFilter(problemID: widget.problemID);
    readGetAllTestCasesViewModel = context.read<GetAllTestCasesViewModel>();
    readGetAllTestCasesViewModel.getAllTestCases(problemID: widget.problemID);
  }

  @override
  Widget build(BuildContext context) {
    watchGetAllTestCasesViewModel = context.watch<GetAllTestCasesViewModel>();
    filter = watchGetAllTestCasesViewModel.state.filter.copyWith();
    return _buildBody();
  }


  Widget _buildBody() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Expanded(
            child: TestCasesListWidget(problemID: widget.problemID),
          ),
        ),
        SizedBox(width:300,child: _buildFilterSection()),
      ],
    );
  }


  Widget _buildFilterSection() {
    return IntrinsicWidth(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomCard(
          title: "Filter",
          actions: [
            IconButton(onPressed: onClearFilter, icon: Icon(Icons.clear)),
          ],
          child: Expanded(
            child: SingleChildScrollView(
              child: FilterChipGroupsWidget(
                chipGroups: {
                  'Is Public': ['Yes', 'No'],
                  'Is Sample': ['Yes', 'No'],
                },
                chipIndexSelectedInGroup: {
                  'Is Public':
                      (filter.isPublic == null ? -1 : (filter.isPublic! ? 0 : 1)),
                  'Is Sample':
                      (filter.isSample == null ? -1 : (filter.isSample! ? 0 : 1)),
                },
                onSelected: onFilterChipSelected,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onFilterChanged() async {
    await readGetAllTestCasesViewModel.getAllTestCases(
      problemID: filter.problemID,
      isPublic: filter.isPublic,
      isSample: filter.isSample
    );
  }

  void onClearFilter() {
    filter = GetAllTestCasesFilter(problemID: widget.problemID);
    _onFilterChanged();
  }

  void onFilterChipSelected(String group, int indexItem, bool selected) {
    if (group == "Is Public") {
      if (!selected) {
        filter = filter.copyWith(clearIsPublic: true);
      } else if (indexItem == 0) {
        filter = filter.copyWith(isPublic: true);
      } else {
        filter = filter.copyWith(isPublic: false);
      }
    } else {
      if (!selected) {
        filter = filter.copyWith(clearIsSample: true);
      } else if (indexItem == 0) {
        filter = filter.copyWith(isSample: true);
      } else {
        filter = filter.copyWith(isSample: false);
      }
    }

    _onFilterChanged();
  }
}
