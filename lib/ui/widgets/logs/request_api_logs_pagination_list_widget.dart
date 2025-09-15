import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/models/logs/request_api_log_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/logs/request_api_log_card_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/users/user_card_widget.dart';
import 'package:problem_solving_dashboard/view_models/log/get_request_api_logs_page_view_model.dart';
import 'package:provider/provider.dart';
import '../../../models/users/user_model.dart';
import '../../../view_models/user/get_users_page_view_model.dart';
import '../custom_card.dart';
import '../custom_error_widget.dart';
import '../custom_progress_indicator.dart';
import '../pagination_widget.dart';

class RequestApiLogsPaginationListWidget extends StatefulWidget {
  final int pageSize;

  const RequestApiLogsPaginationListWidget({super.key, required this.pageSize});

  @override
  State<RequestApiLogsPaginationListWidget> createState() =>
      _RequestApiLogsPaginationListWidgetState();
}

class _RequestApiLogsPaginationListWidgetState
    extends State<RequestApiLogsPaginationListWidget> {
  late GetRequestApiLogsPageViewModel readGetRequestApiLogsPageViewModel;
  late GetRequestApiLogsPageViewModel watchGetRequestApiLogsPageViewModel;

  @override
  void initState() {
    super.initState();
    readGetRequestApiLogsPageViewModel =
        context.read<GetRequestApiLogsPageViewModel>();
    readGetRequestApiLogsPageViewModel.loadRequestApiLogsPage(
      page: 1,
      limit: widget.pageSize,
    );
  }

  @override
  Widget build(BuildContext context) {
    watchGetRequestApiLogsPageViewModel = context.watch<GetRequestApiLogsPageViewModel>();

    int totalPages =
        watchGetRequestApiLogsPageViewModel
            .state
            .requestApiLogPages[watchGetRequestApiLogsPageViewModel.state.currentPageNumber]
            ?.totalPages ??
        1;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          _buildRefreshButtons(),
          Expanded(
            child: CustomCard(
                title: "User List",
                child: watchGetRequestApiLogsPageViewModel.state.isLoading
                    ? Center(
                  child: CustomProgressIndicator(
                    text: "Loading logs ...",
                  ),
                )
                    : watchGetRequestApiLogsPageViewModel.state.error != null
                    ? CustomErrorWidget(
                  title: "Failed load logs",
                  content:
                  watchGetRequestApiLogsPageViewModel.state.error
                      .toString(),
                  onRetryTap: () {
                    watchGetRequestApiLogsPageViewModel.loadRequestApiLogsPage(
                      withOldFilter: true,
                      page:
                      watchGetRequestApiLogsPageViewModel
                          .state
                          .currentPageNumber,
                      limit: widget.pageSize,
                    );
                  },
                )
                    : Expanded(
                  child: _buildRequestApiLogsListView(
                    watchGetRequestApiLogsPageViewModel
                            .state
                            .requestApiLogPages[watchGetRequestApiLogsPageViewModel
                                .state
                                .currentPageNumber]
                            ?.items ??
                        [],
                  ),
                ),
              ),
          ),
          SizedBox(height: 8),
          PaginationWidget(
            totalPages: totalPages,
            currentPage: watchGetRequestApiLogsPageViewModel.state.currentPageNumber,
            onPageChanged: (page) => _onPageChanged(page, widget.pageSize),
          ),
        ],
      ),
    );
  }

  Future<void> _onPageChanged(int pageNumber, int pageSize) async {
    await readGetRequestApiLogsPageViewModel.loadRequestApiLogsPage(
      page: pageNumber,
      limit: widget.pageSize,
      statusCode: watchGetRequestApiLogsPageViewModel.state.filter.statusCode,
      username: watchGetRequestApiLogsPageViewModel.state.filter.username,
      requestType: watchGetRequestApiLogsPageViewModel.state.filter.requestType,
    );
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

  Widget _buildRequestApiLogsListView(List<RequestApiLogModel> logs) {
    return ListView.builder(
      itemCount: logs.length,
      itemBuilder: (context, index) {
        return RequestApiLogCardWidget(
          log: logs[index],
        );
      },
    );
  }

  Future<void> _onRefreshAllPagesPressed() async {
    await readGetRequestApiLogsPageViewModel.refreshAllPages();
  }

  Future<void> _onRefreshCurrentPagePressed() async {
    await readGetRequestApiLogsPageViewModel.refreshPage(
      watchGetRequestApiLogsPageViewModel.state.currentPageNumber,
    );
  }
}
