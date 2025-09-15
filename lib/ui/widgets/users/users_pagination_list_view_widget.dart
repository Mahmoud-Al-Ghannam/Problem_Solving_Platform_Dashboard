import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/ui/widgets/users/user_card_widget.dart';
import 'package:provider/provider.dart';
import '../../../models/users/user_model.dart';
import '../../../view_models/user/get_users_page_view_model.dart';
import '../custom_card.dart';
import '../custom_error_widget.dart';
import '../custom_progress_indicator.dart';
import '../pagination_widget.dart';

class UsersPaginationListViewWidget extends StatefulWidget {
  final int pageSize;
  final void Function(UserModel user, bool newActivation)?
      onToggledUserActivation;
  final void Function(UserModel)? onUserTapped;

  const UsersPaginationListViewWidget({
    super.key,
    required this.pageSize,
    this.onToggledUserActivation,
    this.onUserTapped,
  });

  @override
  State<UsersPaginationListViewWidget> createState() =>
      _UsersPaginationListViewWidgetState();
}

class _UsersPaginationListViewWidgetState
    extends State<UsersPaginationListViewWidget> {
  late GetUsersPageViewModel readGetUsersPageViewModel;
  late GetUsersPageViewModel watchGetUsersPageViewModel;

  @override
  void initState() {
    super.initState();
    readGetUsersPageViewModel = context.read<GetUsersPageViewModel>();
    readGetUsersPageViewModel.loadUsersPage(page: 1, limit: widget.pageSize);
  }

  @override
  Widget build(BuildContext context) {
    watchGetUsersPageViewModel = context.watch<GetUsersPageViewModel>();

    int totalPages = watchGetUsersPageViewModel
            .state
            .usersPages[watchGetUsersPageViewModel.state.currentPageNumber]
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
              child: watchGetUsersPageViewModel.state.isLoading
                  ? Center(
                      child: CustomProgressIndicator(
                        text: "Loading users ...",
                      ),
                    )
                  : watchGetUsersPageViewModel.state.error != null
                      ? CustomErrorWidget(
                          title: "Faild load users",
                          content:
                              watchGetUsersPageViewModel.state.error.toString(),
                          onRetryTap: () {
                            watchGetUsersPageViewModel.loadUsersPage(
                              withOldFilter: true,
                              page: watchGetUsersPageViewModel
                                  .state.currentPageNumber,
                              limit: widget.pageSize,
                            );
                          },
                        )
                      : Expanded(
                          child: _buildUsersListView(
                            watchGetUsersPageViewModel
                                    .state
                                    .usersPages[watchGetUsersPageViewModel
                                        .state.currentPageNumber]
                                    ?.items ??
                                [],
                          ),
                        ),
            ),
          ),
          SizedBox(height: 8),
          PaginationWidget(
            totalPages: totalPages,
            currentPage: watchGetUsersPageViewModel.state.currentPageNumber,
            onPageChanged: (page) => _onPageChanged(page, widget.pageSize),
          ),
        ],
      ),
    );
  }

  Future<void> _onPageChanged(int pageNumber, int pageSize) async {
    await readGetUsersPageViewModel.loadUsersPage(
      page: pageNumber,
      limit: widget.pageSize,
      username: watchGetUsersPageViewModel.state.filter.username,
      isActive: watchGetUsersPageViewModel.state.filter.isActive,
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

  Widget _buildUsersListView(List<UserModel> users) {
    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, index) {
        return UserCardWidget(
          user: users[index],
          onToggledUserActivation: widget.onToggledUserActivation,
          onTap: widget.onUserTapped,
        );
      },
    );
  }

  Future<void> _onRefreshAllPagesPressed() async {
    await readGetUsersPageViewModel.refreshAllPages();
  }

  Future<void> _onRefreshCurrentPagePressed() async {
    await readGetUsersPageViewModel.refreshPage(
      watchGetUsersPageViewModel.state.currentPageNumber,
    );
  }
}
