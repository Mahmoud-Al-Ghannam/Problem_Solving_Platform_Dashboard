import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:problem_solving_dashboard/models/compilers/simple_compile_request_model.dart';
import 'package:problem_solving_dashboard/services/compiler_api_service.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_progress_indicator.dart';
import 'package:problem_solving_dashboard/view_models/compiler/get_compilers_view_model.dart';
import 'package:problem_solving_dashboard/view_models/compiler/simple_compile_view_model.dart';
import 'package:provider/provider.dart';

import 'input_widgets/custom_button_widget.dart';
import 'input_widgets/custom_text_field_widget.dart';

class TestCodeWidget extends StatefulWidget {
  const TestCodeWidget({super.key});

  @override
  State<TestCodeWidget> createState() => _TestCodeWidgetState();
}

class _TestCodeWidgetState extends State<TestCodeWidget> {
  late GetCompilersViewModel readGetCompilersViewModel,
      watchGetCompilersViewModel;
  late SimpleCompileViewModel readSimpleCompileViewModel;
  late SimpleCompileRequestModel compileRequest;
  String output = "";

  @override
  void initState() {
    super.initState();
    readGetCompilersViewModel = context.read<GetCompilersViewModel>();
    readSimpleCompileViewModel = context.read<SimpleCompileViewModel>();
    readGetCompilersViewModel.loadCompilers();
  }

  @override
  Widget build(BuildContext context) {
    watchGetCompilersViewModel = context.watch<GetCompilersViewModel>();
    SimpleCompileViewModel watchSimpleCompileViewModel =
        context.watch<SimpleCompileViewModel>();

    compileRequest = watchSimpleCompileViewModel.state.requestModel;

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
          SizedBox(height: 16),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Expanded(
                    child: CustomTextFieldWidget(
                      label: "Code",
                      maxLines: 100,
                      controller: TextEditingController(
                        text: compileRequest.source,
                      ),
                      onUnfocus: (value) {
                        compileRequest = compileRequest.copyWith(source: value);
                      },
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: CustomTextFieldWidget(
                          label: "Input",
                          controller: TextEditingController(
                            text: compileRequest.input,
                          ),
                          maxLines: 100,
                          onUnfocus: (value) {
                            compileRequest = compileRequest.copyWith(
                              input: value,
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 16),
                      Expanded(
                        child: SizedBox(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: ModalProgressHUD(
                                  inAsyncCall: watchSimpleCompileViewModel.state.isLoading,
                                  child: CustomTextFieldWidget(
                                      label: "Output",
                                      maxLines: 100,
                                      readOnly: true,
                                      controller: TextEditingController(
                                        text:
                                            watchSimpleCompileViewModel
                                                .state
                                                .output,
                                      ),
                                    ),
                                ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          CustomButtonWidget(text: "Test Code", onTap: _onTestCodeTap),
        ],
      ),
    );
  }

  Widget _buildDropDownListOfCompilers(List<String> compilers) {
    return DropdownButton<String>(
      value: compileRequest.compiler.isEmpty ? null : compileRequest.compiler,
      items:
          watchGetCompilersViewModel.state.isLoading
              ? [
                DropdownMenuItem<String>(
                  value: "Loading compilers ...",
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SelectableText("Loading compilers ..."),
                  ),
                ),
              ]
              : compilers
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
        if (! watchGetCompilersViewModel.state.isLoading) {
          compileRequest = compileRequest.copyWith(compiler: value);
          readSimpleCompileViewModel.changeState(requestModel: compileRequest);
        }
      },
    );
  }

  Future<void> _onTestCodeTap() async {
    await readSimpleCompileViewModel.simpleCompile(compileRequest);
  }
}
