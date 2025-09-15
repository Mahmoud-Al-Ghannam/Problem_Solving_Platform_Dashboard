import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/users/user_model.dart';
import 'package:problem_solving_dashboard/services/problem_api_service.dart';
import 'package:problem_solving_dashboard/services/submission_api_service.dart';
import 'package:problem_solving_dashboard/services/user_api_service.dart';
import 'package:problem_solving_dashboard/ui/views/submissions/submission_view.dart';
import 'package:problem_solving_dashboard/ui/widgets/submissions/submissions_pagination_data_table_widget.dart';
import 'package:problem_solving_dashboard/view_models/submission/get_submissions_page_view_model.dart';
import 'package:provider/provider.dart';

import '../../../constants.dart';
import '../../../models/problems/problem_model.dart';
import '../../../models/submissions/submission_model.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/filter_chip_groups_widget.dart';
import '../../widgets/input_widgets/custom_search_text_field.dart';
import '../problems/problem_view.dart';
import '../users/profile_view.dart';

class SubmissionsView extends StatefulWidget {
  static const String id = "SubmissionsView";

  const SubmissionsView({super.key});

  @override
  State<SubmissionsView> createState() => _SubmissionsViewState();
}

class _SubmissionsViewState extends State<SubmissionsView> {
  final TextEditingController _searchProblemIdController =
      TextEditingController();
  final TextEditingController _searchUserIdController = TextEditingController();
  late SubmissionApiService submissionApiService;
  late ProblemApiService problemApiService;
  late UserApiService userApiService;
  late GetSubmissionsPageViewModel readGetSubmissionsPageViewModel;
  GetSubmissionsPageFilter filter = GetSubmissionsPageFilter();

  @override
  void initState() {
    super.initState();
    submissionApiService = context.read<SubmissionApiService>();
    problemApiService = context.read<ProblemApiService>();
    userApiService = context.read<UserApiService>();
    readGetSubmissionsPageViewModel =
        context.read<GetSubmissionsPageViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    var watchGetSubmissionsPageViewModel =
        context.watch<GetSubmissionsPageViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Submissions Management",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Expanded(
            child: SubmissionsPaginationDataTableWidget(
              pageSize: Constants.pageSize,
              onSubmissionTap: (rowIndex, submission) async {
                SubmissionModel submissionModel = await submissionApiService
                    .getDetailedSubmissionByID(submission.submissionID);
                Navigator.of(
                  context,
                ).pushNamed(SubmissionView.id, arguments: submissionModel);
              },
              onProblemTitleTap: (problemTitle, problemID) async {
                ProblemModel problemModel =
                    await problemApiService.getProblemByID(problemID);
                Navigator.of(
                  context,
                ).pushNamed(ProblemView.id, arguments: problemModel);
              },
              onUsernameTap: (username, userID) async {
                UserModel userModel = await userApiService.getUserByID(userID);
                Navigator.of(context).pushNamed(
                  ProfileView.id,
                  arguments: userModel,
                );
              },
            ),
          ),
        ),
        _buildFilterSection(),
      ],
    );
  }

  Widget _buildFilterSection() {
    _searchProblemIdController.text = filter.problemID?.toString() ?? "";
    _searchUserIdController.text = filter.userID?.toString() ?? "";

    return IntrinsicWidth(
      child: CustomCard(
        title: "Filter",
        actions: [
          IconButton(onPressed: onClearFilter, icon: Icon(Icons.clear)),
        ],
        child: Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomSearchTextField(
                  width: 300,
                  controller: _searchProblemIdController,
                  hint: "Enter a problem id",
                  label: "Problem ID",
                  onSubmitted: (value) {
                    filter = filter.copyWith(problemID: int.parse(value));
                    _onFilterChanged();
                  },
                  onCleared: () {
                    filter = filter.copyWith(clearProblemID: true);
                    _onFilterChanged();
                  },
                ),
                SizedBox(height: 8),
                CustomSearchTextField(
                  width: 300,
                  controller: _searchUserIdController,
                  hint: "Enter a user id",
                  label: "User ID",
                  onSubmitted: (value) {
                    filter = filter.copyWith(userID: int.parse(value));
                    _onFilterChanged();
                  },
                  onCleared: () {
                    filter = filter.copyWith(clearUserID: true);
                    _onFilterChanged();
                  },
                ),
                SizedBox(height: 8),
                FilterChipGroupsWidget(
                  chipGroups: {
                    'Vision Scope': ['Only Me', 'All'],
                  },
                  chipIndexSelectedInGroup: {
                    'Vision Scope': (filter.scope == null
                        ? -1
                        : filter.scope == VisionScope.onlyme
                            ? 0
                            : filter.scope == VisionScope.all
                                ? 1
                                : -1),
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
    if (group == "Vision Scope") {
      if (!selected) {
        filter = filter.copyWith(clearScope: true);
      } else if (indexItem == 0) {
        filter = filter.copyWith(scope: VisionScope.onlyme);
      } else if (indexItem == 1) {
        filter = filter.copyWith(scope: VisionScope.all);
      }
    }
    _onFilterChanged();
  }

  Future<void> _onFilterChanged() async {
    readGetSubmissionsPageViewModel.reset();
    await readGetSubmissionsPageViewModel.loadSubmissionsPage(
      page: 1,
      limit: Constants.pageSize,
      problemID: filter.problemID,
      userID: filter.userID,
      scope: filter.scope,
    );
  }

  void onClearFilter() {
    filter = GetSubmissionsPageFilter();
    _onFilterChanged();
  }
}
