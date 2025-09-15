import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/models/users/user_model.dart';
import 'package:problem_solving_dashboard/ui/views/users/profile_view.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_error_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/users/users_pagination_list_view_widget.dart';
import 'package:problem_solving_dashboard/view_models/user/update_user_activation_view_model.dart';
import 'package:provider/provider.dart';

import '../../../constants.dart';
import '../../../helper_methods.dart';
import '../../../view_models/user/get_users_page_view_model.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/filter_chip_groups_widget.dart';
import '../../widgets/input_widgets/custom_search_text_field.dart';

class UsersView extends StatefulWidget {
  static const String id = "UsersView";

  const UsersView({super.key});

  @override
  State<UsersView> createState() => _UsersViewState();
}

class _UsersViewState extends State<UsersView> {
  String? usernameFilter;
  bool? isActiveFilter;
  final TextEditingController _searchController = TextEditingController();
  late GetUsersPageViewModel readGetUsersPageViewModel;
  late UpdateUserActivationViewModel readUpdateUserActivationViewModel;

  @override
  void initState() {
    super.initState();
    readGetUsersPageViewModel = context.read<GetUsersPageViewModel>();
    readUpdateUserActivationViewModel =
        context.read<UpdateUserActivationViewModel>();
  }

  @override
  void dispose() {
    super.dispose();
    _searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var watchGetUsersPageViewModel = context.watch<GetUsersPageViewModel>();
    var watchUpdateUserActivationViewModel =
        context.watch<UpdateUserActivationViewModel>();

    usernameFilter = watchGetUsersPageViewModel.state.filter.username;
    isActiveFilter = watchGetUsersPageViewModel.state.filter.isActive;

    _searchController.text = usernameFilter ?? "";

    bool isLoading =
        watchUpdateUserActivationViewModel.state.isLoading ||
        watchGetUsersPageViewModel.state.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Users Management",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body:
          (watchUpdateUserActivationViewModel.state.error != null
              ? CustomErrorWidget(
                title: "Failed Update User",
                content: watchUpdateUserActivationViewModel.state.error!,
                onCancelTap: () {
                  readUpdateUserActivationViewModel.resetError();
                },
              )
              : watchGetUsersPageViewModel.state.error != null
              ? CustomErrorWidget(
                title: "Failed Load Users",
                content: watchGetUsersPageViewModel.state.error!,
                onCancelTap: () {
                  readGetUsersPageViewModel.resetError();
                },
              )
              : buildBody(context)),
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
                  child: UsersPaginationListViewWidget(
                    pageSize: Constants.pageSize,
                    onUserTapped: _onUserTapped,
                    onToggledUserActivation: (user, newActivation) async {
                      _onToggledUserActivation(context, newActivation, user);
                    },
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

  void _onUserTapped(UserModel user) {
    Navigator.of(context).pushNamed(
      ProfileView.id,
      arguments: user,
    );
  }

  Future<void> _onToggledUserActivation(
    BuildContext context,
    bool newActivation,
    UserModel user,
  ) async {
    {
      await showConfirmDialog(
        context: context,
        title: Text("Confirm"),
        content: Text(
          "Are you sure you want to ${newActivation ? "activate" : "deactivate"} the user (${user.username})",
        ),
        onConfirm: () async {
          await readUpdateUserActivationViewModel.updateUserActivation(
            user.userID,
            newActivation,
          );

          if (readUpdateUserActivationViewModel.state.error == null) {
            readGetUsersPageViewModel.changeUser(
              (u) => u.userID == user.userID,
              (u) => u.copyWith(isActive: newActivation),
            );
          }
        },
      );
    }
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
                  controller: _searchController,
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

                FilterChipGroupsWidget(
                  chipGroups: {
                    'Activation Filter': ['Active', 'Inactive'],
                  },
                  chipIndexSelectedInGroup: {
                    'Activation Filter':
                        (isActiveFilter == null ? -1 : (isActiveFilter! ? 0 : 1)),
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
    if (group == 'Activation Filter') {
      if (!selected) {
        isActiveFilter = null;
      } else if (indexItem == 0) {
        isActiveFilter = true;
      } else {
        isActiveFilter = false;
      }
    }
    _onFilterChanged();
  }

  Future<void> _onFilterChanged() async {
    await readGetUsersPageViewModel.loadUsersPage(
      page: 1,
      limit: Constants.pageSize,
      username: usernameFilter,
      isActive: isActiveFilter,
    );
  }
}
