import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/factories/dio_factory.dart';
import 'package:problem_solving_dashboard/models/problems/update_problem_model.dart';
import 'package:problem_solving_dashboard/services/compiler_api_service.dart';
import 'package:problem_solving_dashboard/services/in_memory_service.dart';
import 'package:problem_solving_dashboard/services/log_api_service.dart';
import 'package:problem_solving_dashboard/services/problem_api_service.dart';
import 'package:problem_solving_dashboard/services/local_storage_service.dart';
import 'package:problem_solving_dashboard/services/statistics_api_service.dart';
import 'package:problem_solving_dashboard/services/submission_api_service.dart';
import 'package:problem_solving_dashboard/services/tag_api_service.dart';
import 'package:problem_solving_dashboard/services/test_case_api_service.dart';
import 'package:problem_solving_dashboard/services/user_api_service.dart';
import 'package:problem_solving_dashboard/testing/test_view.dart';
import 'package:problem_solving_dashboard/ui/views/logs/request_api_logs_view.dart';
import 'package:problem_solving_dashboard/ui/views/problems/add_new_and_update_problem_view.dart';
import 'package:problem_solving_dashboard/ui/views/problems/problem_view.dart';
import 'package:problem_solving_dashboard/ui/views/problems/problems_view.dart';
import 'package:problem_solving_dashboard/ui/views/statistics_view.dart';
import 'package:problem_solving_dashboard/ui/views/submissions/submission_view.dart';
import 'package:problem_solving_dashboard/ui/views/submissions/submissions_view.dart';
import 'package:problem_solving_dashboard/ui/views/users/login_view.dart';
import 'package:problem_solving_dashboard/ui/views/home_view.dart';
import 'package:problem_solving_dashboard/ui/views/users/profile_view.dart';
import 'package:problem_solving_dashboard/ui/views/users/users_view.dart';
import 'package:problem_solving_dashboard/view_models/auth_token_view_model.dart';
import 'package:problem_solving_dashboard/view_models/compiler/get_compilers_view_model.dart';
import 'package:problem_solving_dashboard/view_models/compiler/simple_compile_view_model.dart';
import 'package:problem_solving_dashboard/view_models/log/get_request_api_logs_page_view_model.dart';
import 'package:problem_solving_dashboard/view_models/problem/add_new_problem_view_model.dart';
import 'package:problem_solving_dashboard/view_models/problem/delete_problem_by_id_view_model.dart';
import 'package:problem_solving_dashboard/view_models/problem/get_problems_page_view_model.dart';
import 'package:problem_solving_dashboard/view_models/problem/update_problem_view_model.dart';
import 'package:problem_solving_dashboard/view_models/statistics/get_statistics_view_model.dart';
import 'package:problem_solving_dashboard/view_models/statistics/get_user_activity_statistics_view_model.dart';
import 'package:problem_solving_dashboard/view_models/statistics/get_user_statistics_view_model.dart';
import 'package:problem_solving_dashboard/view_models/submission/get_submissions_page_view_model.dart';
import 'package:problem_solving_dashboard/view_models/submission/submit_view_model.dart';
import 'package:problem_solving_dashboard/view_models/tag/tags_view_model.dart';
import 'package:problem_solving_dashboard/view_models/test_case/get_all_test_cases_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/change_password_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/get_user_by_username_view_model.dart';

// import 'package:problem_solving_dashboard/view_models/user/get_user_by_username_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/login_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/get_users_page_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/update_user_activation_view_model.dart';
import 'package:problem_solving_dashboard/view_models/user/update_user_view_model.dart';
import 'package:provider/provider.dart';

import 'enums.dart';
import 'models/problems/new_problem_model.dart';
import 'models/test_cases/new_test_case_model.dart';

void main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // await Hive.initFlutter();
 // var dir = await getApplicationDocumentsDirectory();
 //  Hive.init(dir.path);


  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthTokenViewModel>(
          create: (context) => AuthTokenViewModel(),
        ),

        ProxyProvider<AuthTokenViewModel, Dio>(
          create: (context) => DioFactory.createDio(),
          update: (context, authTokenViewModel, dio) {
            dio!.options.headers["Authorization"] = "Bearer ${authTokenViewModel.token}";
            return dio;
          },
        ),

        Provider<InMemoryService>(
          create:
              (context) => InMemoryService(),
        ),

        ProxyProvider<Dio, UserApiService>(
          update:
              (context, dio, userApiService) =>
                  (userApiService?..dio = dio) ?? UserApiService(dio: dio),
        ),

        ProxyProvider<Dio, StatisticsApiService>(
          update:
              (context, dio, statisticsApiService) =>
          (statisticsApiService?..dio = dio) ?? StatisticsApiService(dio: dio),
        ),

        ProxyProvider<Dio, LogApiService>(
          update:
              (context, dio, logApiService) =>
          (logApiService?..dio = dio) ?? LogApiService(dio: dio),
        ),

        ProxyProvider<Dio, TestCaseApiService>(
          update:
              (context, dio, testCaseApiService) =>
          (testCaseApiService?..dio = dio) ?? TestCaseApiService(dio: dio),
        ),

        ChangeNotifierProxyProvider<
          UserApiService,
          LoginViewModel
        >(
          create:
              (context) => LoginViewModel(
                userApiService: context.read<UserApiService>(),
              ),
          update:
              (context, userApiService,loginViewModel) =>
                  (loginViewModel
                    ?..userApiService = userApiService) ??
                  LoginViewModel(
                    userApiService: userApiService,
                  ),
        ),

        ProxyProvider<Dio, TagApiService>(
          update:
              (context, dio, tagApiService) =>
                  (tagApiService?..dio = dio) ?? TagApiService(dio: dio),
        ),
        ProxyProvider<Dio, UserApiService>(
          update:
              (context, dio, userApiService) =>
                  (userApiService?..dio = dio) ?? UserApiService(dio: dio),
        ),
        ProxyProvider<Dio, ProblemApiService>(
          update:
              (context, dio, problemApiService) =>
                  (problemApiService?..dio = dio) ??
                  ProblemApiService(dio: dio),
        ),

        ProxyProvider<Dio, SubmissionApiService>(
          update:
              (context, dio, submissionApiService) =>
          (submissionApiService?..dio = dio) ??
              SubmissionApiService(dio: dio),
        ),

        ProxyProvider<Dio, CompilerApiService>(
          update:
              (context, dio, compilerApiService) =>
          (compilerApiService?..dio = dio) ??
              CompilerApiService(dio: dio),
        ),

        ChangeNotifierProxyProvider<
          UserApiService,
          LoginViewModel
        >(
          create:
              (context) => LoginViewModel(
                userApiService: context.read<UserApiService>(),
              ),
          update:
              (context, userApiService, loginViewModel) =>
                  (loginViewModel
                    ?..userApiService = userApiService
                    ) ??
                  LoginViewModel(
                    userApiService: userApiService,
                  ),
        ),

        ChangeNotifierProxyProvider<UserApiService, GetUsersPageViewModel>(
          create:
              (context) => GetUsersPageViewModel(
                userApiService: context.read<UserApiService>(),
              ),
          update:
              (context, userApiService, getAllUsersViewModel) =>
                  (getAllUsersViewModel?..userApiService = userApiService) ??
                  GetUsersPageViewModel(userApiService: userApiService),
        ),

        ChangeNotifierProxyProvider<
          UserApiService,
          UpdateUserActivationViewModel
        >(
          create:
              (context) => UpdateUserActivationViewModel(
                userApiService: context.read<UserApiService>(),
              ),
          update:
              (context, userApiService, updateUserActivationViewModel) =>
                  (updateUserActivationViewModel
                    ?..userApiService = userApiService) ??
                  UpdateUserActivationViewModel(userApiService: userApiService),
        ),

        ChangeNotifierProxyProvider<UserApiService, UpdateUserViewModel>(
          create:
              (context) => UpdateUserViewModel(
                userApiService: context.read<UserApiService>(),
              ),
          update:
              (context, userApiService, updateUserViewModel) =>
                  (updateUserViewModel?..userApiService = userApiService) ??
                  UpdateUserViewModel(userApiService: userApiService),
        ),

        ChangeNotifierProxyProvider<UserApiService, ChangePasswordViewModel>(
          create:
              (context) => ChangePasswordViewModel(
            userApiService: context.read<UserApiService>(),
          ),
          update:
              (context, userApiService, changePasswordViewModel) =>
          (changePasswordViewModel?..userApiService = userApiService) ??
              ChangePasswordViewModel(userApiService: userApiService),
        ),

        ChangeNotifierProxyProvider<UserApiService, GetUserByUsernameViewModel>(
          create:
              (context) => GetUserByUsernameViewModel(
                userApiService: context.read<UserApiService>(),
              ),
          update:
              (context, userApiService, getUserByUsernameViewModel) =>
                  (getUserByUsernameViewModel
                    ?..userApiService = userApiService) ??
                  GetUserByUsernameViewModel(userApiService: userApiService),
        ),

        ChangeNotifierProxyProvider<CompilerApiService, GetCompilersViewModel>(
          create:
              (context) =>
                  GetCompilersViewModel(compilerApiService: context.read<CompilerApiService>()),
          update:
              (context, compilerApiService, getCompilersViewModel) =>
          (getCompilersViewModel?..compilerApiService = compilerApiService) ??
              GetCompilersViewModel(compilerApiService: compilerApiService),
        ),

        ChangeNotifierProxyProvider<CompilerApiService, SimpleCompileViewModel>(
          create:
              (context) =>
                  SimpleCompileViewModel(compilerApiService: context.read<CompilerApiService>()),
          update:
              (context, compilerApiService, simpleCompileViewModel) =>
          (simpleCompileViewModel?..compilerApiService = compilerApiService) ??
              SimpleCompileViewModel(compilerApiService: compilerApiService),
        ),

        ChangeNotifierProxyProvider<TagApiService, TagsViewModel>(
          create:
              (context) =>
                  TagsViewModel(tagApiService: context.read<TagApiService>()),
          update:
              (context, tagApiService, getAllTagsViewModel) =>
                  (getAllTagsViewModel?..tagApiService = tagApiService) ??
                  TagsViewModel(tagApiService: tagApiService),
        ),

        ChangeNotifierProxyProvider<
          ProblemApiService,
          GetProblemsPageViewModel
        >(
          create:
              (context) => GetProblemsPageViewModel(
                problemApiService: context.read<ProblemApiService>(),
              ),
          update:
              (context, problemApiService, getProblemsPageViewModel) =>
                  (getProblemsPageViewModel
                    ?..problemApiService = problemApiService) ??
                  GetProblemsPageViewModel(
                    problemApiService: problemApiService,
                  ),
        ),

        ChangeNotifierProxyProvider<ProblemApiService, AddNewProblemViewModel>(
          create:
              (context) => AddNewProblemViewModel(
                problemApiService: context.read<ProblemApiService>(),
              ),
          update:
              (context, problemApiService, addNewProblemViewModel) =>
                  (addNewProblemViewModel
                    ?..problemApiService = problemApiService) ??
                  AddNewProblemViewModel(problemApiService: problemApiService),
        ),

        ChangeNotifierProxyProvider<ProblemApiService, UpdateProblemViewModel>(
          create:
              (context) => UpdateProblemViewModel(
            problemApiService: context.read<ProblemApiService>(),
          ),
          update:
              (context, problemApiService,updateProblemViewModel) =>
          (updateProblemViewModel
            ?..problemApiService = problemApiService) ??
              UpdateProblemViewModel(problemApiService: problemApiService),
        ),

        ChangeNotifierProxyProvider<ProblemApiService, DeleteProblemProblemByIDViewModel>(
          create:
              (context) => DeleteProblemProblemByIDViewModel(
            problemApiService: context.read<ProblemApiService>(),
          ),
          update:
              (context, problemApiService,deleteProblemProblemByIDViewModel) =>
          (deleteProblemProblemByIDViewModel
            ?..problemApiService = problemApiService) ??
              DeleteProblemProblemByIDViewModel(problemApiService: problemApiService),
        ),

        ChangeNotifierProxyProvider<SubmissionApiService, SubmitViewModel>(
          create:
              (context) => SubmitViewModel(
                submissionApiService: context.read<SubmissionApiService>(),
          ),
          update:
              (context, submissionApiService, submitViewModel) =>
          (submitViewModel
            ?..submissionApiService = submissionApiService) ??
              SubmitViewModel(submissionApiService: submissionApiService),
        ),

        ChangeNotifierProxyProvider<SubmissionApiService, GetSubmissionsPageViewModel>(
          create:
              (context) => GetSubmissionsPageViewModel(
            submissionApiService: context.read<SubmissionApiService>(),
          ),
          update:
              (context, submissionApiService, getSubmissionsPageViewModel) =>
          (getSubmissionsPageViewModel
            ?..submissionApiService = submissionApiService) ??
              GetSubmissionsPageViewModel(submissionApiService: submissionApiService),
        ),

        ChangeNotifierProxyProvider<StatisticsApiService, GetStatisticsViewModel>(
          create:
              (context) => GetStatisticsViewModel(
                statisticsApiService: context.read<StatisticsApiService>(),
          ),
          update:
              (context, statisticsApiService, getStatisticsViewModel) =>
          (getStatisticsViewModel
            ?..statisticsApiService = statisticsApiService) ??
              GetStatisticsViewModel(statisticsApiService: statisticsApiService),
        ),

        ChangeNotifierProxyProvider<StatisticsApiService, GetUserStatisticsViewModel>(
          create:
              (context) => GetUserStatisticsViewModel(
            statisticsApiService: context.read<StatisticsApiService>(),
          ),
          update:
              (context, statisticsApiService, getUserStatisticsViewModel) =>
          (getUserStatisticsViewModel
            ?..statisticsApiService = statisticsApiService) ??
              GetUserStatisticsViewModel(statisticsApiService: statisticsApiService),
        ),

        ChangeNotifierProxyProvider<StatisticsApiService, GetUserActivityStatisticsViewModel>(
          create:
              (context) => GetUserActivityStatisticsViewModel(
            statisticsApiService: context.read<StatisticsApiService>(),
          ),
          update:
              (context, statisticsApiService, getUserActivityStatisticsViewModel) =>
          (getUserActivityStatisticsViewModel
            ?..statisticsApiService = statisticsApiService) ??
              GetUserActivityStatisticsViewModel(statisticsApiService: statisticsApiService),
        ),

        ChangeNotifierProxyProvider<LogApiService, GetRequestApiLogsPageViewModel>(
          create:
              (context) => GetRequestApiLogsPageViewModel(
                logApiService: context.read<LogApiService>(),
          ),
          update:
              (context, logApiService, getRequestApiLogsPageViewModel) =>
          (getRequestApiLogsPageViewModel
            ?..logApiService = logApiService) ??
              GetRequestApiLogsPageViewModel(logApiService: logApiService),
        ),

        ChangeNotifierProxyProvider<TestCaseApiService, GetAllTestCasesViewModel>(
          create:
              (context) => GetAllTestCasesViewModel(
                testCaseApiService: context.read<TestCaseApiService>(),
          ),
          update:
              (context, testCaseApiService, getAllTestCasesViewModel) =>
          (getAllTestCasesViewModel
            ?..testCaseApiService = testCaseApiService) ??
              GetAllTestCasesViewModel(testCaseApiService: testCaseApiService),
        ),

      ],
      child: const ProblemSolvingDashboardApp(),
    ),
  );
}

class ProblemSolvingDashboardApp extends StatelessWidget {
  const ProblemSolvingDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      routes: {
        LoginView.id: (context) => LoginView(),
        HomeView.id: (context) => HomeView(),
        UsersView.id: (context) => UsersView(),
        TestView.id: (context) => TestView(),
        ProfileView.id: (context) => ProfileView(),
        ProblemsView.id: (context) => ProblemsView(),
        AddNewAndUpdateProblemView.id: (context) => AddNewAndUpdateProblemView(),
        ProblemView.id: (context) => ProblemView(),
        SubmissionsView.id: (context) => SubmissionsView(),
        SubmissionView.id: (context) => SubmissionView(),
        StatisticsView.id: (context) => StatisticsView(),
        RequestApiLogsView.id: (context) => RequestApiLogsView(),
      },
      initialRoute: LoginView.id,
    );
  }
}
