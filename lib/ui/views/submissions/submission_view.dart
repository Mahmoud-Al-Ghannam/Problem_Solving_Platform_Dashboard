import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/submissions/submission_test_case_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_card.dart';
import 'package:problem_solving_dashboard/ui/widgets/input_widgets/custom_text_field_widget.dart';
import 'package:provider/provider.dart';

import '../../../models/problems/problem_model.dart';
import '../../../models/submissions/submission_model.dart';
import '../../../models/users/user_model.dart';
import '../../../services/problem_api_service.dart';
import '../../../services/user_api_service.dart';
import '../problems/problem_view.dart';
import '../users/profile_view.dart';

class SubmissionView extends StatefulWidget {
  static const String id = "SubmissionView";

  const SubmissionView({super.key});

  @override
  State<SubmissionView> createState() => _SubmissionViewState();
}

class _SubmissionViewState extends State<SubmissionView> {
  late ProblemApiService problemApiService;
  late UserApiService userApiService;
  SubmissionModel? submission;

  @override
  void initState() {
    super.initState();
    problemApiService = context.read<ProblemApiService>();
    userApiService = context.read<UserApiService>();
  }

  @override
  Widget build(BuildContext context) {
    submission ??=
        ModalRoute.of(context)!.settings.arguments as SubmissionModel;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Submission Info",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            CustomCard(
              title: "Info",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    children: [
                      Text("Created by "),
                      GestureDetector(
                        onTap: _onUsernameTap,
                        child: Text(
                          submission!.username,
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      Text(" at "),
                      Text(
                        submission!.submittedAt.toString(),
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(" for problem "),
                      GestureDetector(
                        onTap: _onProblemTitleTap,
                        child: Text(
                          submission!.problemTitle,
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      Text(" with status "),
                      Text(
                        submission!.status.name,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: submissionStatusToColor(submission!.status),
                        ),
                      ),
                      Text(" and took "),
                      Text(
                        "${submission!.executionTimeMilliseconds}ms",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Wrap(
                    children: [
                      Text("Who can see this submission ? "),
                      Text(
                        submission!.visionScope.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 8),
            _buildCodeSection(),
            SizedBox(height: 8),
            _buildSubmissionTestCases(submission!.submissionsTestCases),
          ],
        ),
      ),
    );
  }

  Widget _buildCodeSection() {
    return CustomCard(
      title: "Source Code",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text("Compiler: ", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(width: 8),
              Text(submission!.compilerName),
            ],
          ),
          Divider(),
          Text("Code:", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(
            height: 8,
          ),
          CustomTextFieldWidget(
            readOnly: true,
            controller: TextEditingController(text: submission!.code),
            minLines: 1,
            maxLines: 100,
          ),
        ],
      ),
    );
  }

  Widget _buildSubmissionTestCases(List<SubmissionTestCaseModel> testCases) {
    return CustomCard(
      title: "Test Cases",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List<Widget>.generate(
          testCases.length,
          (index) => _buildSubmissionTestCase(index, testCases[index]),
        ),
      ),
    );
  }

  Widget _buildSubmissionTestCase(int index, SubmissionTestCaseModel testCase) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Test ${index + 1}",
              style: TextStyle(
                fontSize: 16,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            Divider(),
            Wrap(
              children: [
                Text("Time: ", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("${testCase.executionTimeMilliseconds}ms "),
              ],
            ),
            Text(
              testCase.status.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: submissionStatusToColor(testCase.status),
              ),
            ),
            Divider(),
            ExpansionTile(
                title: Text("Input:",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                        width: double.infinity,
                        child: SelectableText(testCase.input)),
                  )
                ]),
            ExpansionTile(
              title: Text("Output:",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                      width: double.infinity,
                      child: SelectableText(testCase.output)),
                )
              ],
            ),
            ExpansionTile(
              title: Text(
                "Expected Output:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                      width: double.infinity,
                      child: SelectableText(testCase.expectedOutput)),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onUsernameTap() async {
    UserModel userModel = await userApiService.getUserByID(submission!.userID);
    Navigator.of(context).pushNamed(ProfileView.id, arguments: userModel);
  }

  Future<void> _onProblemTitleTap() async {
    ProblemModel problemModel = await problemApiService.getProblemByID(
      submission!.problemID,
    );
    Navigator.of(context).pushNamed(ProblemView.id, arguments: problemModel);
  }
}
