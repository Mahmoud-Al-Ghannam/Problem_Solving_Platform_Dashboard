import 'package:flutter/widgets.dart';
import 'package:problem_solving_dashboard/models/compilers/compiler_model.dart';
import 'package:problem_solving_dashboard/services/compiler_api_service.dart';

import '../../models/compilers/simple_compile_request_model.dart';

class SimpleCompileState {
  final bool isLoading;
  final String? error;
  final SimpleCompileRequestModel requestModel;
  final String output;

  const SimpleCompileState({
    this.isLoading = false,
    this.error,
    this.requestModel = const SimpleCompileRequestModel(
      source: "",
      compiler: "",
      input: "",
    ),
    this.output = "",
  });

  SimpleCompileState copyWith({
    bool? isLoading,
    String? error,
    bool clearError = false,
    SimpleCompileRequestModel? requestModel,
    String? output,
  }) {
    return SimpleCompileState(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
      requestModel: requestModel ?? this.requestModel,
      output: output ?? this.output,
    );
  }
}

class SimpleCompileViewModel extends ChangeNotifier {
  CompilerApiService compilerApiService;
  SimpleCompileState _state = SimpleCompileState();

  SimpleCompileState get state => _state;

  SimpleCompileViewModel({required this.compilerApiService});

  Future<void> simpleCompile(SimpleCompileRequestModel request) async {
    try {
      _state = _state.copyWith(
        clearError: true,
        isLoading: true,
        requestModel: request,
      );
      notifyListeners();

      _state = _state.copyWith(
        output: await compilerApiService.simpleCompile(request),
      );
      notifyListeners();
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed Compile The Code:\n${e.toString()}',
      );
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }

  void changeState({SimpleCompileRequestModel? requestModel, String? output}) {
    _state = _state.copyWith(requestModel: requestModel, output: output);
    notifyListeners();
  }
}
