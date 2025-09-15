import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';
import 'package:problem_solving_dashboard/models/problems/problem_model.dart';
import 'package:problem_solving_dashboard/models/problems/update_problem_model.dart';
import 'package:problem_solving_dashboard/models/test_cases/new_test_case_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/input_widgets/custom_button_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/input_widgets/custom_text_field_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/custom_horizontal_tab_controller_widget.dart';
import 'package:problem_solving_dashboard/ui/widgets/tab_controller/tab_model.dart';
import 'package:problem_solving_dashboard/view_models/compiler/get_compilers_view_model.dart';
import 'package:problem_solving_dashboard/view_models/problem/add_new_problem_view_model.dart';
import 'package:provider/provider.dart';

import '../../../models/problems/new_problem_model.dart';
import '../../../view_models/problem/update_problem_view_model.dart';
import '../../../view_models/tag/tags_view_model.dart';
import '../../widgets/custom_error_widget.dart';
import '../../widgets/custom_progress_indicator.dart';

class AddNewAndUpdateProblemView extends StatefulWidget {
  static const String id = "AddNewProblemView";
  late bool isAddNewMode;

  AddNewAndUpdateProblemView({super.key});

  @override
  State<AddNewAndUpdateProblemView> createState() =>
      _AddNewAndUpdateProblemViewState();
}

class _AddNewAndUpdateProblemViewState
    extends State<AddNewAndUpdateProblemView> {
  late GetCompilersViewModel readGetCompilersViewModel,
      watchGetCompilersViewModel;
  late AddNewProblemViewModel readAddNewProblemViewModel,
      watchAddNewProblemViewModel;
  late UpdateProblemViewModel readUpdateProblemViewModel,
      watchUpdateProblemViewModel;
  late TagsViewModel readTagsViewModel, watchTagsViewModel;
  late NewProblemModel newProblemModel;
  UpdateProblemModel? updateProblemModel;

  @override
  void initState() {
    super.initState();
    readGetCompilersViewModel = context.read<GetCompilersViewModel>();
    readAddNewProblemViewModel = context.read<AddNewProblemViewModel>();
    readUpdateProblemViewModel = context.read<UpdateProblemViewModel>();
    readTagsViewModel = context.read<TagsViewModel>();
    readGetCompilersViewModel.loadCompilers();
    readTagsViewModel.loadTags();
  }

  @override
  Widget build(BuildContext context) {
    var arguments = ModalRoute.of(context)!.settings.arguments;
    if (arguments != null && arguments is ProblemModel) {
      ProblemModel problem = arguments;
      widget.isAddNewMode = false;
      updateProblemModel ??= UpdateProblemModel(
        problemID: problem.problemID,
        title: problem.title,
        generalDescription: problem.generalDescription,
        inputDescription: problem.inputDescription,
        outputDescription: problem.outputDescription,
        note: problem.note,
        tutorial: problem.tutorial,
        difficulty: problem.difficulty,
        tagIDs: problem.tags.map((e) => e.tagID).toList(),
      );
      readUpdateProblemViewModel.changeState(problem: updateProblemModel);
    } else {
      widget.isAddNewMode = true;
    }

    if (widget.isAddNewMode) {
      watchGetCompilersViewModel = context.watch<GetCompilersViewModel>();
      watchAddNewProblemViewModel = context.watch<AddNewProblemViewModel>();
      newProblemModel = watchAddNewProblemViewModel.state.problem;

      if (watchAddNewProblemViewModel.state.error != null) {
        return CustomErrorWidget(
          title: "Error",
          content: watchAddNewProblemViewModel.state.error.toString(),
          onCancelTap: () {
            readAddNewProblemViewModel.resetError();
          },
        );
      }

      if (watchAddNewProblemViewModel.state.isLoading) {
        return SizedBox(
          width: double.infinity,
          child: CustomProgressIndicator(text: "adding problem ..."),
        );
      }
    } else {
      watchUpdateProblemViewModel = context.watch<UpdateProblemViewModel>();

      if (watchUpdateProblemViewModel.state.error != null) {
        return CustomErrorWidget(
          title: "Error",
          content: watchUpdateProblemViewModel.state.error.toString(),
          onCancelTap: () {
            readUpdateProblemViewModel.resetError();
          },
        );
      }

      if (watchUpdateProblemViewModel.state.isLoading) {
        return SizedBox(
          width: double.infinity,
          child: CustomProgressIndicator(text: "updating problem ..."),
        );
      }
    }
    watchTagsViewModel = context.watch<TagsViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isAddNewMode ? "Add New Problem" : "Update Problem",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          children: [
            Expanded(
              child: CustomHorizontalTabControllerWidget(
                contentPadding: EdgeInsets.all(16),
                tabs: [
                  TabModel(tabText: "General", tabContent: _buildGeneralInfo()),
                  if (widget.isAddNewMode)
                    TabModel(
                      tabText: "Solution",
                      tabContent: _buildSolutionInfo(),
                    ),
                  TabModel(tabText: "Tags", tabContent: _buildTagsInfo()),
                  if (widget.isAddNewMode)
                    TabModel(
                      tabText: "Test Cases",
                      tabContent: _buildTestCaseInfo(),
                    ),
                ],
              ),
            ),

            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IntrinsicWidth(
                  child: CustomButtonWidget(
                    text: "Cancel",
                    backgroundColorOnHover: Colors.grey.shade600,
                    textColor: Colors.grey.shade600,
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                SizedBox(width: 8),
                IntrinsicWidth(
                  child: CustomButtonWidget(
                    text: "Submit Problem",
                    onTap: onSubmitProblem,
                  ),
                ),

                SizedBox(width: 16),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
    );
  }

  Widget _buildDropDownListOfCompilers(List<String> compilers) {
    return DropdownButton<String>(
      value:
          newProblemModel.compilerName.isEmpty
              ? null
              : newProblemModel.compilerName,
      items:
          compilers
              .map(
                (c) => DropdownMenuItem<String>(
                  value: c,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(c),
                  ),
                ),
              )
              .toList(),
      onChanged: (value) {
        newProblemModel = newProblemModel.copyWith(compilerName: value);
        readAddNewProblemViewModel.changeState(problem: newProblemModel);
      },
    );
  }

  Widget _buildDropDownListOfDifficulty() {
    return DropdownButton<Difficulty>(
      value:
          widget.isAddNewMode
              ? newProblemModel.difficulty
              : updateProblemModel!.difficulty,
      items:
          Difficulty.values
              .map(
                (d) => DropdownMenuItem<Difficulty>(
                  value: d,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(d.name),
                  ),
                ),
              )
              .toList(),
      onChanged: (value) {
        if (widget.isAddNewMode) {
          newProblemModel = newProblemModel.copyWith(difficulty: value);
          readAddNewProblemViewModel.changeState(problem: newProblemModel);
        } else {
          updateProblemModel = updateProblemModel!.copyWith(difficulty: value);
          readUpdateProblemViewModel.changeState(problem: updateProblemModel);
        }
      },
    );
  }

  Widget _buildGeneralInfo() {
    return Card(
      elevation: 5,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextFieldWidget(
                color: Colors.white,
                label: "Title",
                controller: TextEditingController(
                  text:
                      widget.isAddNewMode
                          ? newProblemModel.title
                          : updateProblemModel!.title,
                ),
                onUnfocus: (value) {
                  if (widget.isAddNewMode) {
                    newProblemModel = newProblemModel.copyWith(title: value);
                    readAddNewProblemViewModel.changeState(
                      problem: newProblemModel,
                    );
                  } else {
                    updateProblemModel = updateProblemModel!.copyWith(
                      title: value,
                    );
                    readUpdateProblemViewModel.changeState(
                      problem: updateProblemModel,
                    );
                  }
                },
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Row(
                    children: [
                      _buildLabel("Difficulty"),
                      SizedBox(width: 16),
                      _buildDropDownListOfDifficulty(),
                    ],
                  ),
                  SizedBox(width: 16),
                  if (widget.isAddNewMode)
                    Expanded(
                      child: CustomTextFieldWidget(
                        label: "Time Limit (ms)",
                        color: Colors.white,
                        controller: TextEditingController(
                          text:
                              newProblemModel.timeLimitMilliseconds.toString(),
                        ),
                        onUnfocus: (value) {
                          newProblemModel = newProblemModel.copyWith(
                            timeLimitMilliseconds: int.parse(value),
                          );
                          readAddNewProblemViewModel.changeState(
                            problem: newProblemModel,
                          );
                        },
                      ),
                    ),
                ],
              ),
              SizedBox(height: 16),
              CustomTextFieldWidget(
                color: Colors.white,
                label: "General Description",
                maxLines: 5,
                controller: TextEditingController(
                  text:
                      widget.isAddNewMode
                          ? newProblemModel.generalDescription
                          : updateProblemModel!.generalDescription,
                ),
                onUnfocus: (value) {
                  if (widget.isAddNewMode) {
                    newProblemModel = newProblemModel.copyWith(
                      generalDescription: value,
                    );
                    readAddNewProblemViewModel.changeState(
                      problem: newProblemModel,
                    );
                  } else {
                    updateProblemModel = updateProblemModel!.copyWith(
                      generalDescription: value,
                    );
                    readUpdateProblemViewModel.changeState(
                      problem: updateProblemModel,
                    );
                  }
                },
              ),
              SizedBox(height: 16),
              CustomTextFieldWidget(
                color: Colors.white,
                label: "Input Description",
                maxLines: 5,
                controller: TextEditingController(
                  text:
                      widget.isAddNewMode
                          ? newProblemModel.inputDescription
                          : updateProblemModel!.inputDescription,
                ),
                onUnfocus: (value) {
                  if (widget.isAddNewMode) {
                    newProblemModel = newProblemModel.copyWith(
                      inputDescription: value,
                    );
                    readAddNewProblemViewModel.changeState(
                      problem: newProblemModel,
                    );
                  } else {
                    updateProblemModel = updateProblemModel!.copyWith(
                      inputDescription: value,
                    );
                    readUpdateProblemViewModel.changeState(
                      problem: updateProblemModel,
                    );
                  }
                },
              ),
              SizedBox(height: 16),
              CustomTextFieldWidget(
                color: Colors.white,
                label: "Output Description",
                maxLines: 5,
                controller: TextEditingController(
                  text:
                      widget.isAddNewMode
                          ? newProblemModel.outputDescription
                          : updateProblemModel!.outputDescription,
                ),
                onUnfocus: (value) {
                  if (widget.isAddNewMode) {
                    newProblemModel = newProblemModel.copyWith(
                      outputDescription: value,
                    );
                    readAddNewProblemViewModel.changeState(
                      problem: newProblemModel,
                    );
                  } else {
                    updateProblemModel = updateProblemModel!.copyWith(
                      outputDescription: value,
                    );
                    readUpdateProblemViewModel.changeState(
                      problem: updateProblemModel,
                    );
                  }
                },
              ),
              SizedBox(height: 16),
              CustomTextFieldWidget(
                color: Colors.white,
                label: "Notes",
                maxLines: 5,
                controller: TextEditingController(
                  text:
                      widget.isAddNewMode
                          ? newProblemModel.note
                          : updateProblemModel!.note,
                ),
                onUnfocus: (value) {
                  if (widget.isAddNewMode) {
                    newProblemModel = newProblemModel.copyWith(note: value);
                    readAddNewProblemViewModel.changeState(
                      problem: newProblemModel,
                    );
                  } else {
                    updateProblemModel = updateProblemModel!.copyWith(
                      note: value,
                    );
                    readUpdateProblemViewModel.changeState(
                      problem: updateProblemModel,
                    );
                  }
                },
              ),
              SizedBox(height: 16),
              CustomTextFieldWidget(
                color: Colors.white,
                label: "Tutorial",
                maxLines: 5,
                controller: TextEditingController(
                  text:
                      widget.isAddNewMode
                          ? newProblemModel.tutorial
                          : updateProblemModel!.tutorial,
                ),
                onUnfocus: (value) {
                  if (widget.isAddNewMode) {
                    newProblemModel = newProblemModel.copyWith(tutorial: value);
                    readAddNewProblemViewModel.changeState(
                      problem: newProblemModel,
                    );
                  } else {
                    updateProblemModel = updateProblemModel!.copyWith(
                      tutorial: value,
                    );
                    readUpdateProblemViewModel.changeState(
                      problem: updateProblemModel,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSolutionInfo() {
    return Column(
      children: [
        Row(
          children: [
            _buildLabel("Compiler used for solution code"),
            SizedBox(width: 16),
            _buildDropDownListOfCompilers(
              watchGetCompilersViewModel.state.compilers
                  .map((e) => e.compilerName)
                  .toList(),
            ),
          ],
        ),
        SizedBox(height: 16),
        Expanded(
          child: CustomTextFieldWidget(
            label: "Solution Code",
            maxLines: 100,
            controller: TextEditingController(
              text: newProblemModel.solutionCode,
            ),
            onUnfocus: (value) {
              newProblemModel = newProblemModel.copyWith(solutionCode: value);
              readAddNewProblemViewModel.changeState(problem: newProblemModel);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTagsInfo() {
    if (watchTagsViewModel.state.error != null) {
      return CustomErrorWidget(
        title: "Error",
        content: watchTagsViewModel.state.error.toString(),
        onCancelTap: () {
          readTagsViewModel.resetError();
        },
      );
    }

    if (watchTagsViewModel.state.actionStatus == ActionStatus.loading) {
      return SizedBox(
        width: double.infinity,
        child: CustomProgressIndicator(text: "Loading tags ..."),
      );
    }

    var tagIDs =
        widget.isAddNewMode
            ? newProblemModel.tagIDs
            : updateProblemModel!.tagIDs;
    return Wrap(
      children: List<Widget>.generate(watchTagsViewModel.state.tags.length, (
        index,
      ) {
        var tag = watchTagsViewModel.state.tags[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: FilterChip(
            label: Text(tag.name),
            selected: tagIDs.any((t) => t == tag.tagID),
            onSelected: (selected) {
              if (selected) {
                if (!tagIDs.any((t) => t == tag.tagID)) {
                  tagIDs.add(tag.tagID);
                }
              } else {
                tagIDs.removeWhere((t) => t == tag.tagID);
              }

              if (widget.isAddNewMode) {
                newProblemModel = newProblemModel.copyWith(tagIDs: tagIDs);
                readAddNewProblemViewModel.changeState(
                  problem: newProblemModel,
                );
              } else {
                updateProblemModel = updateProblemModel!.copyWith(
                  tagIDs: tagIDs,
                );
                readUpdateProblemViewModel.changeState(
                  problem: updateProblemModel,
                );
              }
            },
          ),
        );
      }),
    );
  }

  Widget _buildTestCaseInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Card(
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.separated(
                itemCount: newProblemModel.testCases.length,
                itemBuilder: (context, index) {
                  return _buildNewTestCaseItem(index);
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 16);
                },
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            IntrinsicWidth(
              child: CustomButtonWidget(
                backgroundColorOnHover: Colors.green.shade600,
                textColor: Colors.green.shade600,
                text: "Add Test Case",
                onTap: () {
                  NewTestCaseModel testCase = NewTestCaseModel(
                    input: "",
                    isPublic: true,
                    isSample: false,
                  );

                  newProblemModel = newProblemModel.copyWith(
                    testCases: newProblemModel.testCases..add(testCase),
                  );
                  readAddNewProblemViewModel.changeState(problem: newProblemModel);
                },
              ),
            ),
            SizedBox(width: 8,),
            IntrinsicWidth(
              child: CustomButtonWidget(
                backgroundColorOnHover: Colors.grey.shade600,
                textColor: Colors.grey.shade600,
                text: "Choose text files",
                onTap: _onChooseTextFilesForTestCases
              ),
            ),
            SizedBox(width: 8,),
            IntrinsicWidth(
              child: CustomButtonWidget(
                  backgroundColorOnHover: Colors.red.shade600,
                  textColor: Colors.red.shade600,
                  text: "Delete All",
                  onTap: () {
                    newProblemModel = newProblemModel.copyWith(
                      testCases: [],
                    );
                    readAddNewProblemViewModel.changeState(problem: newProblemModel);
                  }
              ),
            ),
          ],
        ),

      ],
    );
  }

  Widget _buildNewTestCaseItem(int index) {
    NewTestCaseModel testCase = newProblemModel.testCases[index];
    return Card(
      color: Colors.grey.shade100,
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Test Case #${index + 1}"),
            CustomTextFieldWidget(
              color: Colors.white,
              hint: "Enter input for this test case",
              maxLines: 3,
              controller: TextEditingController(text: testCase.input),
              onUnfocus: (value) {
                newProblemModel = newProblemModel.copyWith(
                  testCases:
                      newProblemModel.testCases
                        ..[index] = testCase.copyWith(input: value),
                );
                readAddNewProblemViewModel.changeState(
                  problem: newProblemModel,
                );
              },
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Spacer(),
                Row(
                  children: [
                    Text("Public"),
                    SizedBox(width: 4),
                    Checkbox(
                      value: testCase.isPublic,
                      onChanged: (value) {
                        newProblemModel = newProblemModel.copyWith(
                          testCases:
                              newProblemModel.testCases
                                ..[index] = testCase.copyWith(isPublic: value),
                        );
                        readAddNewProblemViewModel.changeState(
                          problem: newProblemModel,
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(width: 8),
                Row(
                  children: [
                    Text("Sample"),
                    SizedBox(width: 4),
                    Checkbox(
                      value: testCase.isSample,
                      onChanged: (value) {
                        newProblemModel = newProblemModel.copyWith(
                          testCases:
                              newProblemModel.testCases
                                ..[index] = testCase.copyWith(isSample: value),
                        );
                        readAddNewProblemViewModel.changeState(
                          problem: newProblemModel,
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(width: 8),
                IntrinsicWidth(
                  child: CustomButtonWidget(
                    backgroundColorOnHover: Colors.red.shade600,
                    textColor: Colors.red.shade600,
                    text: "Remove",
                    onTap: () {
                      newProblemModel = newProblemModel.copyWith(
                        testCases:
                            readAddNewProblemViewModel.state.problem.testCases
                              ..removeAt(index),
                      );
                      readAddNewProblemViewModel.changeState(
                        problem: newProblemModel,
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> onSubmitProblem() async {
    if (widget.isAddNewMode) {
      await readAddNewProblemViewModel.addNewProblem();
    } else {
      await readUpdateProblemViewModel.updateProblem();
    }
  }

  Future<void> _onChooseTextFilesForTestCases() async {
    List<String> testCaseInputs = await pickAndReadTextFiles();

    var newTestCases = testCaseInputs.map((e) => NewTestCaseModel(
      input: e,
      isPublic: true,
      isSample: false,
    )).toList();

    newProblemModel = newProblemModel.copyWith(
      testCases: newProblemModel.testCases..addAll(newTestCases),
    );
    readAddNewProblemViewModel.changeState(problem: newProblemModel);

    return Future.value();
  }
}
