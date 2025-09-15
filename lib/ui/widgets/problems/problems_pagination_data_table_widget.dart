import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/tags/tag_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/bidirectional_scroll_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/input_widgets/custom_button_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_card.dart';
import 'package:problem_solving_dashboard/ui/widgets/pagination_widget.dart';
import 'package:problem_solving_dashboard/view_models/problem/get_problems_page_view_model.dart';
import 'package:provider/provider.dart';
import '../../../models/page_model.dart';
import '../../../models/problems/short_problem_model.dart';
import '../custom_error_widget.dart';
import '../custom_progress_indicator.dart';

class ProblemsPaginationDataTableWidget extends StatefulWidget {
  final int pageSize;
  final void Function()? onAddNewProblemButtonTap;
  final void Function(int rowIndex, ShortProblemModel problem)? onProblemTap;
  final void Function(int problemID)? onDeleteProblemTap;
  final GetProblemsPageFilter filter;
  final void Function(String username, int userID)? onUsernameTap;

  const ProblemsPaginationDataTableWidget({
    super.key,
    required this.pageSize,
    this.onAddNewProblemButtonTap,
    this.onProblemTap,
    this.filter = const GetProblemsPageFilter(),
    this.onDeleteProblemTap,
    this.onUsernameTap,
  });

  @override
  State<ProblemsPaginationDataTableWidget> createState() =>
      _ProblemsPaginationDataTableWidgetState();
}

class _ProblemsPaginationDataTableWidgetState
    extends State<ProblemsPaginationDataTableWidget> {
  late GetProblemsPageViewModel readGetProblemsPageViewModel;
  late GetProblemsPageViewModel watchGetProblemsPageViewModel;

  @override
  void initState() {
    super.initState();
    readGetProblemsPageViewModel = context.read<GetProblemsPageViewModel>();
    readGetProblemsPageViewModel.loadProblemsPage(
      page: 1,
      limit: widget.pageSize,
      title: widget.filter.title,
      createdBy: widget.filter.createdBy,
      isSystemProblem: widget.filter.isSystemProblem,
      isDeleted: widget.filter.isDeleted,
      tryingStatusForUser: widget.filter.tryingStatusForUser,
      tryingStatus: widget.filter.tryingStatus,
      tags: widget.filter.tags,
      difficulty: widget.filter.difficulty,
      createdAt: widget.filter.createdAt,
    );
  }

  @override
  Widget build(BuildContext context) {
    watchGetProblemsPageViewModel = context.watch<GetProblemsPageViewModel>();

    int totalPages = watchGetProblemsPageViewModel
            .state
            .problemsPages[
                watchGetProblemsPageViewModel.state.currentPageNumber]
            ?.totalPages ??
        1;

    // if (watchGetProblemsPageViewModel.error != null) {
    //   return CustomErrorWidget(
    //     title: "Error",
    //     content: watchGetProblemsPageViewModel.error.toString(),
    //     onCancelTap: () {},
    //     onRetryTap: () {},
    //   );
    // }

    Widget? addNewProblemButton = _buildAddNewProblemButton();
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          _buildRefreshButtons(),
          Expanded(
            child: CustomCard(
              actions:
                  (addNewProblemButton == null ? null : [addNewProblemButton]),
              title: "Problem List",
              child: watchGetProblemsPageViewModel.state.isLoading
                  ? Center(
                      child: CustomProgressIndicator(
                        text: "Loading problems ...",
                      ),
                    )
                  : watchGetProblemsPageViewModel.state.error != null
                      ? CustomErrorWidget(
                          title: "Faild load problems",
                          content: watchGetProblemsPageViewModel.state.error
                              .toString(),
                          onRetryTap: () {
                            watchGetProblemsPageViewModel.loadProblemsPage(
                              withOldFilter: true,
                              page: watchGetProblemsPageViewModel
                                  .state.currentPageNumber,
                              limit: widget.pageSize,
                            );
                          },
                        )
                      : Expanded(
                          child: _buildDataTable(
                            watchGetProblemsPageViewModel
                                    .state
                                    .problemsPages[watchGetProblemsPageViewModel
                                        .state.currentPageNumber]
                                    ?.items ??
                                [],
                            context,
                          ),
                        ),
            ),
          ),
          SizedBox(height: 8),
          PaginationWidget(
            totalPages: totalPages,
            currentPage: watchGetProblemsPageViewModel.state.currentPageNumber,
            onPageChanged: (page) => _onPageChanged(page, widget.pageSize),
          ),
        ],
      ),
    );
  }

  Future<void> _onPageChanged(int pageNumber, int pageSize) async {
    await readGetProblemsPageViewModel.loadProblemsPage(
      page: pageNumber,
      limit: widget.pageSize,
      title: watchGetProblemsPageViewModel.state.filter.title,
      createdAt: watchGetProblemsPageViewModel.state.filter.createdAt,
      difficulty: watchGetProblemsPageViewModel.state.filter.difficulty,
      tags: watchGetProblemsPageViewModel.state.filter.tags,
      tryingStatus: watchGetProblemsPageViewModel.state.filter.tryingStatus,
      tryingStatusForUser:
          watchGetProblemsPageViewModel.state.filter.tryingStatusForUser,
      isDeleted: watchGetProblemsPageViewModel.state.filter.isDeleted,
      isSystemProblem:
          watchGetProblemsPageViewModel.state.filter.isSystemProblem,
      createdBy: watchGetProblemsPageViewModel.state.filter.createdBy,
    );
  }

  void _onRowTap(int rowIndex, ShortProblemModel problem) {
    widget.onProblemTap?.call(rowIndex, problem);
  }

  Widget _buildRefreshButtons() {
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        IconButton(
          onPressed: _onRefreshAllPagesPressed,
          icon: IntrinsicWidth(
            child: Row(
              children: [
                Text("Refresh All"),
                SizedBox(width: 8),
                Icon(Icons.refresh),
              ],
            ),
          ),
        ),
        IconButton(
          onPressed: _onRefreshCurrentPagePressed,
          icon: IntrinsicWidth(
            child: Row(
              children: [
                Text("Refresh Page"),
                SizedBox(width: 8),
                Icon(Icons.refresh),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDataTable(
    List<ShortProblemModel> problems,
    BuildContext context,
  ) {
    return BidirectionalScrollWidget(
      child: DataTable(
        showCheckboxColumn: false,
        dataTextStyle: TextStyle(fontWeight: FontWeight.bold),
        headingTextStyle: TextStyle(fontWeight: FontWeight.bold),
        headingRowColor:
            WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
          if (states.contains(WidgetState.hovered)) {
            return Colors.grey.shade100;
          }
          return null; // Use the default value.
        }),
        columns: _createColumns(),
        rows: _createRows(problems),
      ),
    );
  }

  List<DataColumn> _createColumns() {
    return <DataColumn>[
      DataColumn(label: Text("")),
      DataColumn(label: Text("ID")),
      DataColumn(label: Text("Title")),
      DataColumn(label: Text("Created By")),
      DataColumn(label: Text("Deleted By")),
      DataColumn(label: Text("Difficulty")),
      DataColumn(label: Text("Trying Status")),
      DataColumn(label: Text("Solutions")),
      DataColumn(label: Text("Attempts")),
      DataColumn(label: Text("Sys. Problem ?")),
      DataColumn(label: Text("Tags")),
    ];
  }

  List<DataRow> _createRows(List<ShortProblemModel> problems) {
    return List<DataRow>.generate(problems.length, (index) {
      return DataRow(
        onSelectChanged: (selected) {
          _onRowTap(index, problems[index]);
        },
        cells: _createCells(problems[index]),
      );
    });
  }

  List<DataCell> _createCells(ShortProblemModel problem) {
    return <DataCell>[
      DataCell(
        GestureDetector(
          onTap: () => widget.onDeleteProblemTap?.call(problem.problemID),
          child: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey.shade300),
            child: Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ),
      ),
      DataCell(Text(problem.problemID.toString())),
      DataCell(Text(problem.title)),
      DataCell(
        GestureDetector(
          onTap: () => widget.onUsernameTap
              ?.call(problem.createdByUsername, problem.createdByID),
          child: Text(
            problem.createdByUsername,
            style: TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ),
      DataCell(
        Text(
          problem.deletedByUsername ?? "",
          style: TextStyle(color: Colors.red),
        ),
      ),
      DataCell(_buildDifficultyWidget(problem.difficulty)),
      DataCell(_buildTryingStatusWidget(problem.tryingStatus)),
      DataCell(Text(problem.solutionsCount.toString())),
      DataCell(Text(problem.attemptsCount.toString())),
      DataCell(
        Text(
          (problem.isSystemProblem ? "YES" : "NO"),
          style: TextStyle(
            color: (problem.isSystemProblem ? Colors.green : Colors.red),
          ),
        ),
      ),
      DataCell(_buildTagsWidget(problem.tags)),
    ];
  }

  Widget _buildTagWidget(TagModel tag) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(textAlign: TextAlign.center, tag.name),
    );
  }

  Widget _buildTagsWidget(List<TagModel> tags) {
    ScrollController scroll = ScrollController();
    return SizedBox(
      width: 300,
      child: Scrollbar(
        controller: scroll,
        child: SingleChildScrollView(
          controller: scroll,
          scrollDirection: Axis.horizontal,
          child: Wrap(
            children: tags
                .map(
                  (t) => Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: _buildTagWidget(t),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyWidget(Difficulty difficulty) {
    return Text(
      textAlign: TextAlign.center,
      difficulty.name,
      style: TextStyle(color: difficultyToColor(difficulty)),
    );
  }

  Widget _buildTryingStatusWidget(TryingStatusOfProblem? tryingStatus) {
    return Text(
      textAlign: TextAlign.center,
      tryingStatus?.name ?? "NULL",
      style: TextStyle(color: tryingStatusToColor(tryingStatus)),
    );
  }

  Future<void> _onRefreshAllPagesPressed() async {
    readGetProblemsPageViewModel.refreshAllPages();
  }

  Future<void> _onRefreshCurrentPagePressed() async {
    await readGetProblemsPageViewModel.refreshPage(
      watchGetProblemsPageViewModel.state.currentPageNumber,
    );
  }

  Widget? _buildAddNewProblemButton() {
    if (widget.onAddNewProblemButtonTap == null) return null;
    return IntrinsicWidth(
      child: CustomButtonWidget(
        text: "Add New Problem",
        suffixIcon: Icons.add_circle_outline,
        onTap: widget.onAddNewProblemButtonTap,
      ),
    );
  }
}
