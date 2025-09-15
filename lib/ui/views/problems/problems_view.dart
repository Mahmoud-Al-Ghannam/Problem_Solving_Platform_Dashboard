import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/problems/problem_model.dart';
import 'package:problem_solving_dashboard/services/problem_api_service.dart';
import 'package:problem_solving_dashboard/ui/views/problems/add_new_and_update_problem_view.dart';
import 'package:problem_solving_dashboard/ui/views/problems/problem_view.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_error_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_progress_indicator.dart';
import 'package:problem_solving_dashboard/ui/widgets/problems/problems_pagination_data_table_widget.dart';
import 'package:problem_solving_dashboard/view_models/problem/delete_problem_by_id_view_model.dart';
import 'package:problem_solving_dashboard/view_models/tag/tags_view_model.dart';
import 'package:provider/provider.dart';

import '../../../constants.dart';
import '../../../models/tags/tag_model.dart';
import '../../../models/users/user_model.dart';
import '../../../services/user_api_service.dart';
import '../../../view_models/problem/get_problems_page_view_model.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/input_widgets/custom_search_text_field.dart';
import '../../widgets/filter_chip_groups_widget.dart';
import '../users/profile_view.dart';

class ProblemsView extends StatefulWidget {
  static const String id = "ProblemsView";

  const ProblemsView({super.key});

  @override
  State<ProblemsView> createState() => _ProblemsViewState();
}

class _ProblemsViewState extends State<ProblemsView> {
  late ProblemApiService problemApiService;
  final TextEditingController _searchTitleController = TextEditingController();
  final TextEditingController _searchTryingStatusForUserController =
      TextEditingController();
  final TextEditingController _searchCreatorController =
      TextEditingController();
  GetProblemsPageFilter filter = GetProblemsPageFilter();
  late GetProblemsPageViewModel readGetProblemsPageViewModel;
  late TagsViewModel readTagsViewModel;
  late TagsViewModel watchTagsViewModel;
  late UserApiService userApiService;
  late DeleteProblemProblemByIDViewModel readDeleteProblemViewModel,
      watchDeleteProblemViewModel;
  List<int> tagsFilter = [];

  @override
  void initState() {
    super.initState();
    problemApiService = context.read<ProblemApiService>();
    readGetProblemsPageViewModel = context.read<GetProblemsPageViewModel>();
    readTagsViewModel = context.read<TagsViewModel>();
    readDeleteProblemViewModel =
        context.read<DeleteProblemProblemByIDViewModel>();
    readTagsViewModel.loadTags();
    userApiService = context.read<UserApiService>();
  }

  @override
  Widget build(BuildContext context) {
    watchDeleteProblemViewModel =
        context.watch<DeleteProblemProblemByIDViewModel>();
    var watchGetProblemsPageViewModel =
        context.watch<GetProblemsPageViewModel>();
    watchTagsViewModel = context.watch<TagsViewModel>();
    filter = watchGetProblemsPageViewModel.state.filter.copyWith();
    tagsFilter = filter.tags
            ?.split(',')
            .map((e) => int.tryParse(e) ?? 0)
            .where((e) => e != 0)
            .toList() ??
        [];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Problems Management",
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
            child: ProblemsPaginationDataTableWidget(
                pageSize: Constants.pageSize,
                filter: filter,
                onAddNewProblemButtonTap: () {
                  Navigator.of(context)
                      .pushNamed(AddNewAndUpdateProblemView.id);
                },
                onProblemTap: (rowIndex, problem) async {
                  ProblemModel problemModel =
                      await problemApiService.getProblemByID(problem.problemID);
                  Navigator.of(
                    context,
                  ).pushNamed(ProblemView.id, arguments: problemModel);
                },
                onDeleteProblemTap: (int problemID) async {
                  readDeleteProblemViewModel.deleteProblem(problemID);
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
    _searchTitleController.text = filter.title ?? "";
    _searchTryingStatusForUserController.text =
        filter.tryingStatusForUser?.toString() ?? "";
    _searchCreatorController.text = filter.createdBy?.toString() ?? "";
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
                  controller: _searchTitleController,
                  hint: "Enter a title",
                  label: "Title",
                  onSubmitted: (value) {
                    filter = filter.copyWith(title: value);
                    _onFilterChanged();
                  },
                  onCleared: () {
                    filter = filter.copyWith(clearTitle: true);
                    _onFilterChanged();
                  },
                ),
                SizedBox(height: 8),
                CustomSearchTextField(
                  width: 300,
                  controller: _searchTryingStatusForUserController,
                  hint: "Enter user id for showing user's trying status",
                  label: "Trying Status For User",
                  onSubmitted: (value) {
                    filter = filter.copyWith(
                        tryingStatusForUser: int.tryParse(value));
                    _onFilterChanged();
                  },
                  onCleared: () {
                    filter = filter.copyWith(clearTryingStatusForUser: true);
                    _onFilterChanged();
                  },
                ),
                SizedBox(height: 8),
                CustomSearchTextField(
                  width: 300,
                  controller: _searchCreatorController,
                  hint: "Enter a creator user id",
                  label: "Creator",
                  onSubmitted: (value) {
                    filter = filter.copyWith(createdBy: int.tryParse(value));
                    _onFilterChanged();
                  },
                  onCleared: () {
                    _onFilterChanged();
                  },
                ),
                SizedBox(height: 8),
                FilterChipGroupsWidget(
                  chipGroups: {
                    'Trying Status': ['Solved', 'Tried', 'Not Try'],
                    'Deletion': ['Deleted', 'Not Deleted'],
                    'Source Type': ["System", "User"],
                    'Difficulty': ["Easy", "Medium", "Hard"],
                  },
                  chipIndexSelectedInGroup: {
                    'Deletion': (filter.isDeleted == null
                        ? -1
                        : (filter.isDeleted! ? 0 : 1)),
                    'Source Type': (filter.isSystemProblem == null
                        ? -1
                        : (filter.isSystemProblem! ? 0 : 1)),
                    'Difficulty': (filter.difficulty == null
                        ? -1
                        : filter.difficulty == Difficulty.Easy
                            ? 0
                            : filter.difficulty == Difficulty.Medium
                                ? 1
                                : filter.difficulty == Difficulty.Hard
                                    ? 2
                                    : -1),
                    'Trying Status': (filter.tryingStatus == null
                        ? -1
                        : filter.tryingStatus == TryingStatusOfProblem.Solved
                            ? 0
                            : filter.tryingStatus == TryingStatusOfProblem.Tried
                                ? 1
                                : filter.tryingStatus ==
                                        TryingStatusOfProblem.NotTry
                                    ? 2
                                    : -1),
                  },
                  onSelected: onFilterChipSelected,
                ),
                _buildTagsFilter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTagWidget(TagModel tag) {
    bool tagSelected = tagsFilter.any((t) => t == tag.tagID);
    Color? labelColor =
        (tagSelected ? Theme.of(context).colorScheme.onSecondary : null);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: FilterChip(
        label: Text(tag.name, style: TextStyle(color: labelColor)),
        selectedColor: Theme.of(context).colorScheme.secondary,
        selected: tagSelected,
        onSelected: (selected) {
          onTagFilterSelected(tag, selected);
        },
      ),
    );
  }

  Widget _buildTagsFilter() {
    return SizedBox(
      width: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Tags",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 4),
          watchTagsViewModel.state.actionStatus == ActionStatus.loading
              ? Center(child: CustomProgressIndicator(text: "Loading tags ..."))
              : watchTagsViewModel.state.error != null
                  ? CustomErrorWidget(
                      title: "Faild load tags",
                      content: watchTagsViewModel.state.error.toString(),
                      onRetryTap: () {
                        readTagsViewModel.loadTags();
                      },
                    )
                  : Wrap(
                      children: watchTagsViewModel.state.tags
                          .map((t) => _buildTagWidget(t))
                          .toList(),
                    ),
        ],
      ),
    );
  }

  // Future<void> _selectDate(BuildContext context) async {
  //   final DateTime? picked = await showDatePicker(
  //       context: context,
  //       initialDate: selectedDate,
  //       firstDate: DateTime(2015, 8),
  //       lastDate: DateTime(2101));
  //   if (picked != null && picked != selectedDate) {
  //     setState(() {
  //       selectedDate = picked;
  //     });
  //   }
  // }

  void onFilterChipSelected(group, indexItem, selected) {
    if (group == "Deletion") {
      if (!selected) {
        filter = filter.copyWith(clearIsDeleted: true);
      } else if (indexItem == 0) {
        filter = filter.copyWith(isDeleted: true);
      } else {
        filter = filter.copyWith(isDeleted: false);
      }
    } else if (group == "Source Type") {
      if (!selected) {
        filter = filter.copyWith(clearIsSystemProblem: true);
      } else if (indexItem == 0) {
        filter = filter.copyWith(isSystemProblem: true);
      } else {
        filter = filter.copyWith(isSystemProblem: false);
      }
    } else if (group == "Difficulty") {
      if (!selected) {
        filter = filter.copyWith(clearDifficulty: true);
      } else if (indexItem == 0) {
        filter = filter.copyWith(difficulty: Difficulty.Easy);
      } else if (indexItem == 1) {
        filter = filter.copyWith(difficulty: Difficulty.Medium);
      } else {
        filter = filter.copyWith(difficulty: Difficulty.Hard);
      }
    } else if (group == "Trying Status") {
      if (!selected) {
        filter = filter.copyWith(clearTryingStatus: true);
      } else if (indexItem == 0) {
        filter = filter.copyWith(tryingStatus: TryingStatusOfProblem.Solved);
      } else if (indexItem == 1) {
        filter = filter.copyWith(tryingStatus: TryingStatusOfProblem.Tried);
      } else {
        filter = filter.copyWith(tryingStatus: TryingStatusOfProblem.NotTry);
      }
    }
    _onFilterChanged();
  }

  void onTagFilterSelected(TagModel tag, bool selected) {
    if (selected) {
      tagsFilter.add(tag.tagID);
    } else {
      tagsFilter.removeWhere((t) => t == tag.tagID);
    }
    filter = filter.copyWith(tags: tagsFilter.map((t) => t).toList().join(","));
    _onFilterChanged();
  }

  Future<void> _onFilterChanged() async {
    readGetProblemsPageViewModel.reset();
    await readGetProblemsPageViewModel.loadProblemsPage(
      page: 1,
      limit: Constants.pageSize,
      title: filter.title,
      createdBy: filter.createdBy,
      isSystemProblem: filter.isSystemProblem,
      isDeleted: filter.isDeleted,
      tryingStatusForUser: filter.tryingStatusForUser,
      tryingStatus: filter.tryingStatus,
      tags: filter.tags,
      difficulty: filter.difficulty,
      createdAt: filter.createdAt,
    );
  }

  void onClearFilter() {
    filter = GetProblemsPageFilter();
    _onFilterChanged();
  }
}
