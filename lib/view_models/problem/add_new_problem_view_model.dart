import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/problems/new_problem_model.dart';
import 'package:problem_solving_dashboard/models/test_cases/new_test_case_model.dart';
import 'package:problem_solving_dashboard/services/problem_api_service.dart';

import '../../helper_methods.dart';

class AddNewProblemState {
  final NewProblemModel problem;
  final bool isLoading;
  final String? error;

  AddNewProblemState({
    required this.problem,
    required this.isLoading,
    this.error,
  });

  AddNewProblemState copyWith({
    NewProblemModel? problem,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return AddNewProblemState(
      error: (clearError ? null : error ?? this.error),
      isLoading: isLoading ?? this.isLoading,
      problem: problem ?? this.problem,
    );
  }
}

class AddNewProblemViewModel extends ChangeNotifier {
  AddNewProblemState _state = AddNewProblemState(
    problem: NewProblemModel(
      compilerName: "",
      title: "",
      generalDescription: "",
      inputDescription: "",
      outputDescription: "",
      solutionCode: "",
      note: "",
      tutorial: "",
      difficulty: Difficulty.Easy,
      timeLimitMilliseconds: 0,
      tagIDs: [],
      testCases: [],
    ),
    isLoading: false,
  );

  AddNewProblemState get state => _state;
  ProblemApiService problemApiService;

  AddNewProblemViewModel({required this.problemApiService});

  Future<void> addNewProblem() async {
    try {
      _state = _state.copyWith(isLoading: true, clearError: true);
      notifyListeners();

      await problemApiService.addNewProblem(_state.problem);
    } on DioException catch (e) {
      String error = getErrorFromDioException(e);

      _state = _state.copyWith(error: error);
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed adding problem:\n${e.toString()}',
      );
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }

  void resetError() {
    _state = _state.copyWith(clearError: true, isLoading: false);
    notifyListeners();
  }

  void changeState({
    NewProblemModel? problem,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    _state = _state.copyWith(
      problem: problem,
      isLoading: isLoading,
      error: error,
      clearError: clearError
    );
    notifyListeners();
  }
}
