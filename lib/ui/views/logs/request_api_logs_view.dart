import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/models/users/user_model.dart';
import 'package:problem_solving_dashboard/ui/views/users/profile_view.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_error_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/logs/request_api_logs_pagination_list_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/users/users_pagination_list_view_widget.dart';
import 'package:problem_solving_dashboard/view_models/log/get_request_api_logs_page_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/update_user_activation_view_model.dart';
import 'package:provider/provider.dart';

import '../../../constants.dart';
import '../../../helper_methods.dart';
import '../../../view_models/user/get_users_page_view_model.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/filter_chip_groups_widget.dart';
import '../../widgets/input_widgets/custom_search_text_field.dart';

class RequestApiLogsView extends StatefulWidget {
  static const String id = "RequestApiLogsView";

  const RequestApiLogsView({super.key});

  @override
  State<RequestApiLogsView> createState() => _RequestApiLogsViewState();
}

class _RequestApiLogsViewState extends State<RequestApiLogsView> {
  String? usernameFilter;
  String? endpointFilter;
  String? requestTypeFilter;
  int? statusCodeFilter;

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _endpointController = TextEditingController();
  final TextEditingController _statusCodeController = TextEditingController();
  late GetRequestApiLogsPageViewModel readGetRequestApiLogsPageViewModel;

  @override
  void initState() {
    super.initState();
    readGetRequestApiLogsPageViewModel =
        context.read<GetRequestApiLogsPageViewModel>();
  }

  @override
  void dispose() {
    super.dispose();
    _usernameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var watchGetRequestApiLogsPageViewModel =
        context.watch<GetRequestApiLogsPageViewModel>();

    usernameFilter = watchGetRequestApiLogsPageViewModel.state.filter.username;
    statusCodeFilter =
        watchGetRequestApiLogsPageViewModel.state.filter.statusCode;
    requestTypeFilter =
        watchGetRequestApiLogsPageViewModel.state.filter.requestType;

    _usernameController.text = usernameFilter ?? "";
    _statusCodeController.text = statusCodeFilter?.toString() ?? "";

    bool isLoading = watchGetRequestApiLogsPageViewModel.state.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Request Api Logs Management",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: watchGetRequestApiLogsPageViewModel.state.error != null
          ? CustomErrorWidget(
              title: "Failed Load Request Api Logs",
              content: watchGetRequestApiLogsPageViewModel.state.error!,
              onCancelTap: () {
                readGetRequestApiLogsPageViewModel.resetError();
              },
            )
          : buildBody(context),
    );
  }

  Widget buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Expanded(
                  child: RequestApiLogsPaginationListWidget(
                    pageSize: Constants.pageSize,
                  ),
                ),
              ],
            ),
          ),
          _buildFilterSection(),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return IntrinsicWidth(
      child: CustomCard(
        title: "Filter",
        child: Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomSearchTextField(
                  width: 300,
                  controller: _usernameController,
                  hint: "Enter a username",
                  label: "Username",
                  onSubmitted: (value) {
                    usernameFilter = value;
                    _onFilterChanged();
                  },
                  onCleared: () {
                    usernameFilter = "";
                    _onFilterChanged();
                  },
                ),
                SizedBox(height: 8),
                CustomSearchTextField(
                  width: 300,
                  controller: _statusCodeController,
                  hint: "Enter a status code",
                  label: "Status Code",
                  onSubmitted: (value) {
                    statusCodeFilter = int.tryParse(value);
                    _onFilterChanged();
                  },
                  onCleared: () {
                    statusCodeFilter = null;
                    _onFilterChanged();
                  },
                ),
                SizedBox(height: 8),
                CustomSearchTextField(
                  width: 300,
                  controller: _endpointController,
                  hint: "Enter a endpoint",
                  label: "Endpoint",
                  onSubmitted: (value) {
                    endpointFilter = value;
                    _onFilterChanged();
                  },
                  onCleared: () {
                    endpointFilter = "";
                    _onFilterChanged();
                  },
                ),
                SizedBox(height: 8),
                FilterChipGroupsWidget(
                  chipGroups: {
                    'Request Type': ['GET', 'PUT', 'POST', 'DELETE'],
                  },
                  chipIndexSelectedInGroup: {
                    'Request Type': requestTypeFilter == "GET"
                        ? 0
                        : requestTypeFilter == "PUT"
                            ? 1
                            : requestTypeFilter == "POST"
                                ? 2
                                : requestTypeFilter == "DELETE"
                                    ? 3
                                    : -1
                  },
                  onSelected: onFilterChipSelected,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onFilterChipSelected(group, indexItem, selected) {
    if (group == 'Request Type') {
      if (!selected) {
        requestTypeFilter = null;
      } else if (indexItem == 0) {
        requestTypeFilter = "GET";
      } else if (indexItem == 1) {
        requestTypeFilter = "PUT";
      } else if (indexItem == 2) {
        requestTypeFilter = "POST";
      } else if (indexItem == 3) {
        requestTypeFilter = "DELETE";
      } else {
        requestTypeFilter = null;
      }
    }
    _onFilterChanged();
  }

  Future<void> _onFilterChanged() async {
    await readGetRequestApiLogsPageViewModel.loadRequestApiLogsPage(
      page: 1,
      limit: Constants.pageSize,
      username: usernameFilter,
      endpoint: endpointFilter,
      statusCode: statusCodeFilter,
      requestType: requestTypeFilter,
    );
  }
}
