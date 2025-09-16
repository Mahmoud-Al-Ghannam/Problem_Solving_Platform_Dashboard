import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/constants.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';
import 'package:problem_solving_dashboard/models/problems/problem_model.dart';
import 'package:problem_solving_dashboard/models/submissions/submit_model.dart';
import 'package:problem_solving_dashboard/models/test_cases/test_case_model.dart';
import 'package:problem_solving_dashboard/services/problem_api_service.dart';
import 'package:problem_solving_dashboard/services/submission_api_service.dart';
import 'package:problem_solving_dashboard/ui/views/problems/add_new_and_update_problem_view.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_error_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/input_widgets/custom_button_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/submissions/submissions_pagination_data_table_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/custom_horizontal_tab_controller_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/tab_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/test_cases/test_cases_list_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/test_cases/test_cases_list_with_filter_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/test_code_widget.dart';
import 'package:problem_solving_dashboard/view_models/submission/get_submissions_page_view_model.dart';
import 'package:problem_solving_dashboard/view_models/submission/submit_view_model.dart';
import 'package:provider/provider.dart';

import '../../../models/tags/tag_model.dart';
import '../../../models/users/user_model.dart';
import '../../../services/user_api_service.dart';
import '../../../view_models/compiler/get_compilers_view_model.dart';
import '../../widgets/input_widgets/custom_text_field_widget.dart';
import '../users/profile_view.dart';

class ProblemView extends StatefulWidget {
  static const String id = "ProblemView";

  const ProblemView({super.key});

  @override
  State<ProblemView> createState() => _ProblemViewState();
}

class _ProblemViewState extends State<ProblemView> {
  late UserApiService userApiService;
  late ProblemApiService problemApiService;
  ProblemModel? problem;
  late SubmitModel submitModel;
  late GetCompilersViewModel readGetCompilersViewModel;
  late GetCompilersViewModel watchGetCompilersViewModel;

  late SubmitViewModel readSubmitViewModel;
  late SubmitViewModel watchSubmitViewModel;

  @override
  void initState() {
    super.initState();
    readSubmitViewModel = context.read<SubmitViewModel>();
    readGetCompilersViewModel = context.read<GetCompilersViewModel>();
    readGetCompilersViewModel.loadCompilers();
    userApiService = context.read<UserApiService>();
    problemApiService = context.read<ProblemApiService>();
  }

  @override
  Widget build(BuildContext context) {
    watchGetCompilersViewModel = context.watch<GetCompilersViewModel>();
    watchSubmitViewModel = context.watch<SubmitViewModel>();

    problem ??= ModalRoute.of(context)!.settings.arguments as ProblemModel;
    submitModel = watchSubmitViewModel.state.submitModel.copyWith(
      problemID: problem!.problemID,
    );
    readSubmitViewModel.changeState(submitModel: submitModel);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Problem Info",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: CustomHorizontalTabControllerWidget(
        tabs: [
          TabModel(tabText: "Problem", tabContent: _buildProblemInfo()),
          TabModel(tabText: "Submit", tabContent: _buildSubmitSection(context)),
          TabModel(tabText: "Test Code", tabContent: TestCodeWidget()),
          TabModel(tabText: "Tutorial", tabContent: _buildTutorialSection()),
          TabModel(
              tabText: "Submissions", tabContent: _buildSubmissionsSection()),
          TabModel(tabText: "Test Cases", tabContent: _buildTestCasesSection()),
        ],
      ),
    );
  }

  Widget _buildProblemInfo() {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SelectableText(
                  "${problem!.problemID}. ${problem!.title}", //"Watermelon",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              Center(
                  child: SelectableText(
                      "time limit per test: ${problem!.timeLimitMilliseconds} ms")),
              Center(
                child: GestureDetector(
                  onTap: () => _onEditProblemTap(context),
                  child: Text(
                    "Edit Problem",
                    style: TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 4,),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Created By",
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    GestureDetector(
                      onTap: () =>
                          _onCreatingProblemTap(context, problem!.createdByID),
                      child: Text(
                        problem!.createdByUsername,
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Text(
                      "At ${problem!.createdAt}",
                    ),
                    SizedBox(
                      width: 8,
                    ),
                  ],
                ),
              ),
              if (problem!.deletedByUsername != null)
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Deleted By",
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      GestureDetector(
                        onTap: () => _onCreatingProblemTap(
                            context, problem!.deletedByID!),
                        child: Text(
                          problem!.deletedByUsername!,
                          style: TextStyle(
                            color: Colors.red,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              SizedBox(height: 4,),
              Center(
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: difficultyToColor(problem!.difficulty),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    problem!.difficulty.name,
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Text(""),
              SelectableText(
                problem!
                    .generalDescription, //"One hot summer day Pete and his friend Billy decided to buy a watermelon. They chose the biggest and the ripest one, in their opinion. After that the watermelon was weighed, and the scales showed w kilos. They rushed home, dying of thirst, and decided to divide the berry, however they faced a hard problem.\nPete and Billy are great fans of even numbers, that's why they want to divide the watermelon in such a way that each of the two parts weighs even number of kilos, at the same time it is not obligatory that the parts are equal. The boys are extremely tired and want to start their meal as soon as possible, that's why you should help them and find out, if they can divide the watermelon in the way they want. For sure, each of them should get a part of positive weight.",
              ),
              Text(""),
              SelectableText(
                "Input",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              SelectableText(
                problem!
                    .inputDescription, //"The first (and the only) input line contains integer number w (1≤w≤100) — the weight of the watermelon bought by the boys.",
              ),
              Text(""),
              SelectableText(
                "Output",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              SelectableText(
                problem!
                    .outputDescription, //"Print YES, if the boys can divide the watermelon into two parts, each of them weighing even number of kilos; and NO in the opposite case.",
              ),
              Text(""),
              SelectableText(
                "Example",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              ...List<Widget>.generate(problem!.sampleTestCases.length, (
                index,
              ) {
                return _buildSampleTestCase(problem!.sampleTestCases[index]);
              }),
              Text(""),
              if (problem!.note != null && problem!.note!.isNotEmpty) ...[
                SelectableText(
                  "Note",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                SelectableText(
                  problem!.note ??
                      "", //"For example, the boys can divide the watermelon into two parts of 2 and 6 kilos respectively (another variant — two parts of 4 and 4 kilos).",
                ),
              ],
              _buildTagsProblem(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSampleTestCase(TestCaseModel testCase) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SelectableText(
                "Input",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              SelectableText(testCase.input),
              Divider(height: 2),
              SelectableText(
                "Output",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              SelectableText(testCase.output),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitSection(BuildContext context) {
    if (watchSubmitViewModel.state.error != null) {
      return CustomErrorWidget(
        title: "Failed Submit",
        content: watchSubmitViewModel.state.error.toString(),
        onRetryTap: () {
          readSubmitViewModel.submit(submitModel);
        },
        onCancelTap: () {
          readSubmitViewModel.changeState(clearError: true);
        },
      );
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            children: [
              SelectableText(
                "Compiler used for submission code",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              SizedBox(width: 16),
              _buildDropDownListOfCompilers(
                watchGetCompilersViewModel.state.compilers
                    .map((e) => e.compilerName)
                    .toList(),
              ),
            ],
          ),
          Row(
            children: [
              SelectableText(
                "Vision scope for your submission",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              SizedBox(width: 16),
              _buildDropDownListOfVisionScope(),
            ],
          ),
          SizedBox(height: 16),
          Expanded(
            child: CustomTextFieldWidget(
              label: "Submission Code",
              maxLines: 100,
              controller: TextEditingController(text: submitModel.code),
              onUnfocus: (value) {
                submitModel = submitModel.copyWith(code: value);
                readSubmitViewModel.changeState(submitModel: submitModel);
              },
            ),
          ),
          SizedBox(height: 16),
          CustomButtonWidget(
            text: "Submit",
            onTap: _onSubmitTap,
            inAsyncCall: watchSubmitViewModel.state.isLoading,
          ),
        ],
      ),
    );
  }

  Widget _buildTutorialSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Solution Code:",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Divider(),
            SizedBox(
              height: 8,
            ),
            CustomTextFieldWidget(
              readOnly: true,
              controller: TextEditingController(text: problem!.solutionCode),
              minLines: 1,
              maxLines: 100,
            ),
            SizedBox(
              height: 16,
            ),
            Text("Tutorial:", style: TextStyle(fontWeight: FontWeight.bold)),
            Divider(),
            SizedBox(
              height: 8,
            ),
            SelectableText((problem!.tutorial?.trim().isEmpty ?? true)
                ? "There is no tutorial"
                : problem!.tutorial!),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmissionsSection() {
    return SubmissionsPaginationDataTableWidget(
      pageSize: Constants.pageSize,
      filter: GetSubmissionsPageFilter(problemID: problem!.problemID),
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
    );
  }

  Widget _buildTestCasesSection() {
    return TestCasesListWithFilterWidget(problemID: problem!.problemID);
  }

  Future<void> _onSubmitTap() async {
    await readSubmitViewModel.submit(submitModel);
  }

  Widget _buildDropDownListOfCompilers(List<String> compilers) {
    return DropdownButton<String>(
      value: submitModel.compilerName.isEmpty ? null : submitModel.compilerName,
      items: compilers
          .map(
            (c) => DropdownMenuItem<String>(
              value: c,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SelectableText(c),
              ),
            ),
          )
          .toList(),
      onChanged: (value) {
        submitModel = submitModel.copyWith(compilerName: value);
        readSubmitViewModel.changeState(submitModel: submitModel);
      },
    );
  }

  Widget _buildDropDownListOfVisionScope() {
    return DropdownButton<VisionScope>(
      value: submitModel.visionScope,
      items: VisionScope.values
          .map(
            (d) => DropdownMenuItem<VisionScope>(
              value: d,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SelectableText(d.name),
              ),
            ),
          )
          .toList(),
      onChanged: (value) {
        submitModel = submitModel.copyWith(visionScope: value);
        readSubmitViewModel.changeState(submitModel: submitModel);
      },
    );
  }

  Widget _buildTagWidget(TagModel tag) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Chip(label: SelectableText(tag.name)),
    );
  }

  Widget _buildTagsProblem() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SelectableText(
          "Tags",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        SizedBox(height: 4),
        Wrap(children: problem!.tags.map((t) => _buildTagWidget(t)).toList()),
      ],
    );
  }

  void _onEditProblemTap(BuildContext context) {
    Navigator.of(context)
        .pushNamed(AddNewAndUpdateProblemView.id, arguments: problem);
  }

  Future<void> _onCreatingProblemTap(
      BuildContext context, int creatorID) async {
    UserModel userModel = await userApiService.getUserByID(creatorID);
    Navigator.of(context).pushNamed(
      ProfileView.id,
      arguments: userModel,
    );
  }
}
