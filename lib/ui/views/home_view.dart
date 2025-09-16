import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/services/in_memory_service.dart';
import 'package:problem_solving_dashboard/services/local_storage_service.dart';
import 'package:problem_solving_dashboard/services/user_api_service.dart';
import 'package:problem_solving_dashboard/ui/views/logs/request_api_logs_view.dart';
import 'package:problem_solving_dashboard/ui/views/statistics_view.dart';
import 'package:problem_solving_dashboard/ui/views/problems/problems_view.dart';
import 'package:problem_solving_dashboard/ui/views/submissions/submissions_view.dart';
import 'package:problem_solving_dashboard/ui/views/tags/tags_view.dart';
import 'package:problem_solving_dashboard/ui/views/users/profile_view.dart';
import 'package:problem_solving_dashboard/ui/views/users/users_view.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_progress_indicator.dart';
import 'package:problem_solving_dashboard/ui/widgets/logs/request_api_log_card_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/problems/problem_card_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/custom_horizontal_tab_controller_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/tab_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/custom_vertical_tab_controller_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/test_code_widget.dart';
import 'package:provider/provider.dart';
import '../../constants.dart';
import '../../models/logs/request_api_log_model.dart';

class HomeView extends StatefulWidget {
  static const String id = "HomeView";

  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late UserApiService userApiService;
  late InMemoryService inMemoryService;

  @override
  void initState() {
    super.initState();
    userApiService = context.read<UserApiService>();
    inMemoryService = context.read<InMemoryService>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.grey.shade200,
            child: Row(
              children: [
                SizedBox(width: 8),
                Text(
                  "S",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                Text(
                  "kills ",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "O",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                Text(
                  "verflow",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: IconButton(
                    onPressed: () async {
                      Navigator.of(context).pushNamed(
                        ProfileView.id,
                        arguments: await userApiService.getUserByUsername(
                          inMemoryService.getUsername() ?? "",
                        ),
                      );
                    },
                    icon: Image.asset(
                      width: 40,
                      height: 40,
                      Constants.defaultProfileImage,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: CustomHorizontalTabControllerWidget(
              tabs: [
                TabModel(tabText: "Statistics", tabContent: StatisticsView()),
                TabModel(tabText: "Users", tabContent: UsersView()),
                TabModel(tabText: "Problems", tabContent: ProblemsView()),
                TabModel(tabText: "Tags", tabContent: TagsView()),
                TabModel(tabText: "Submissions", tabContent: SubmissionsView()),
                TabModel(
                  tabText: "Test Code",
                  tabContent: Scaffold(
                    appBar: AppBar(
                      title: Text(
                        "Test Code",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    body: TestCodeWidget(),
                  ),
                ),
                TabModel(
                    tabText: "Request Logs", tabContent: RequestApiLogsView()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
