import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/models/submissions/short_submission_model.dart';
import 'package:problem_solving_dashboard/view_models/submission/get_submissions_page_view_model.dart';
import 'package:provider/provider.dart';

import '../../../enums.dart';
import '../bidirectional_scroll_widget.dart';
import '../custom_card.dart';
import '../custom_error_widget.dart';
import '../custom_progress_indicator.dart';
import '../pagination_widget.dart';

class SubmissionsPaginationDataTableWidget extends StatefulWidget {
  final int pageSize;
  final void Function(int rowIndex, ShortSubmissionModel submission)?
  onSubmissionTap;
  final void Function(String problemTitle, int problemID)?
  onProblemTitleTap;
  final void Function(String username, int userID)? onUsernameTap;
  final GetSubmissionsPageFilter filter;

  const SubmissionsPaginationDataTableWidget({
    super.key,
    required this.pageSize,
    this.onSubmissionTap,
    this.filter = const GetSubmissionsPageFilter(),
    this.onProblemTitleTap,
    this.onUsernameTap,
  });

  @override
  State<SubmissionsPaginationDataTableWidget> createState() =>
      _SubmissionsPaginationDataTableWidgetState();
}

class _SubmissionsPaginationDataTableWidgetState
    extends State<SubmissionsPaginationDataTableWidget> {
  late GetSubmissionsPageViewModel readGetSubmissionsPageViewModel,
      watchGetSubmissionsPageViewModel;

  @override
  void initState() {
    super.initState();

    readGetSubmissionsPageViewModel =
        context.read<GetSubmissionsPageViewModel>();
    readGetSubmissionsPageViewModel.loadSubmissionsPage(
      page: 1,
      limit: widget.pageSize,
      userID: widget.filter.userID,
      problemID: widget.filter.problemID,
      scope: widget.filter.scope,
    );
  }

  @override
  Widget build(BuildContext context) {
    watchGetSubmissionsPageViewModel =
        context.watch<GetSubmissionsPageViewModel>();

    int totalPages =
        watchGetSubmissionsPageViewModel
            .state
            .submissionsPages[watchGetSubmissionsPageViewModel
                .state
                .currentPageNumber]
            ?.totalPages ??
        1;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          _buildRefreshButtons(),
          Expanded(
            child: CustomCard(
              title: "Submission List",
              child:
                  watchGetSubmissionsPageViewModel.state.isLoading
                      ? Center(
                        child: CustomProgressIndicator(
                          text: "Loading submissions ...",
                        ),
                      )
                      : watchGetSubmissionsPageViewModel.state.error != null
                      ? CustomErrorWidget(
                        title: "Failed load submissions",
                        content:
                            watchGetSubmissionsPageViewModel.state.error
                                .toString(),
                        onRetryTap: () {
                          watchGetSubmissionsPageViewModel.loadSubmissionsPage(
                            withOldFilter: true,
                            page:
                                watchGetSubmissionsPageViewModel
                                    .state
                                    .currentPageNumber,
                            limit: widget.pageSize,
                          );
                        },
                      )
                      : Expanded(
                        child: _buildDataTable(
                          watchGetSubmissionsPageViewModel
                                  .state
                                  .submissionsPages[watchGetSubmissionsPageViewModel
                                      .state
                                      .currentPageNumber]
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
            currentPage:
                watchGetSubmissionsPageViewModel.state.currentPageNumber,
            onPageChanged: (page) => _onPageChanged(page, widget.pageSize),
          ),
        ],
      ),
    );
  }

  Future<void> _onPageChanged(int pageNumber, int pageSize) async {
    await readGetSubmissionsPageViewModel.loadSubmissionsPage(
      page: pageNumber,
      limit: pageSize,
      userID: watchGetSubmissionsPageViewModel.state.filter.userID,
      problemID: watchGetSubmissionsPageViewModel.state.filter.problemID,
      scope: watchGetSubmissionsPageViewModel.state.filter.scope,
    );
  }

  void _onRowTap(int rowIndex, ShortSubmissionModel submission) {
    widget.onSubmissionTap?.call(rowIndex, submission);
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
    List<ShortSubmissionModel> submissions,
    BuildContext context,
  ) {
    return BidirectionalScrollWidget(
      child: DataTable(
        showCheckboxColumn: false,
        dataTextStyle: TextStyle(fontWeight: FontWeight.bold),
        headingTextStyle: TextStyle(fontWeight: FontWeight.bold),
        headingRowColor: WidgetStateProperty. resolveWith<Color?>((Set<WidgetState> states) {
          if (states. contains(WidgetState. hovered)) {
            return Colors.grey.shade100;
          }
          return null;  // Use the default value.
        }),
        columns: _createColumns(),
        rows: _createRows(submissions),
      ),
    );
  }

  List<DataColumn> _createColumns() {
    return <DataColumn>[
      DataColumn(label: Text("Submission ID")),
      DataColumn(label: Text("User ID")),
      DataColumn(label: Text("Username")),
      DataColumn(label: Text("Problem ID")),
      DataColumn(label: Text("Problem Title")),
      DataColumn(label: Text("Compiler Name")),
      DataColumn(label: Text("Status")),
      DataColumn(label: Text("Time MS")),
      DataColumn(label: Text("Submitted At")),
      DataColumn(label: Text("Vision Scope")),
    ];
  }

  List<DataRow> _createRows(List<ShortSubmissionModel> submissions) {
    return List<DataRow>.generate(submissions.length, (index) {
      return DataRow(
        onSelectChanged: (selected) {
          _onRowTap(index, submissions[index]);
        },
        cells: _createCells(submissions[index]),
      );
    });
  }

  List<DataCell> _createCells(ShortSubmissionModel submission) {
    return <DataCell>[
      DataCell(Text(submission.submissionID.toString())),
      DataCell(Text(submission.userID.toString())),
      DataCell(
        GestureDetector(
          onTap: () => widget.onUsernameTap?.call(submission.username,submission.userID),
          child: Text(
            submission.username,
            style: TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ),
      DataCell(Text(submission.problemID.toString())),
      DataCell(
        GestureDetector(
          onTap: () => widget.onProblemTitleTap?.call(submission.problemTitle,submission.problemID),
          child: Text(
            submission.problemTitle,
            style: TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ),
      DataCell(Text(submission.compilerName)),
      DataCell(
        Text(
          submission.status.name,
          style: TextStyle(color: submissionStatusToColor(submission.status)),
        ),
      ),
      DataCell(Text(submission.executionTimeMilliseconds.toString())),
      DataCell(Text(submission.submittedAt.toString())),
      DataCell(
        Row(
          children: [
            Text(submission.visionScope.name),
            SizedBox(width: 8),
            Icon(
              submission.visionScope == VisionScope.all
                  ? Icons.public
                  : Icons.public_off,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    ];
  }

  Future<void> _onRefreshAllPagesPressed() async {
    readGetSubmissionsPageViewModel.refreshAllPages();
  }

  Future<void> _onRefreshCurrentPagePressed() async {
    await readGetSubmissionsPageViewModel.refreshPage(
      watchGetSubmissionsPageViewModel.state.currentPageNumber,
    );
  }
}
