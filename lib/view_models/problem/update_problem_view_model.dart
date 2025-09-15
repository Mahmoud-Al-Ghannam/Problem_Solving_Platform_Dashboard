import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';
import 'package:problem_solving_dashboard/models/problems/update_problem_model.dart';

import '../../enums.dart';
import '../../services/problem_api_service.dart';

class UpdateProblemState {
  final UpdateProblemModel problem;
  final bool isLoading;
  final String? error;

  UpdateProblemState({
    required this.problem,
    required this.isLoading,
    this.error,
  });

  UpdateProblemState copyWith({
    UpdateProblemModel? problem,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return UpdateProblemState(
      error: (clearError ? null : error ?? this.error),
      isLoading: isLoading ?? this.isLoading,
      problem: problem ?? this.problem,
    );
  }
}

class UpdateProblemViewModel extends ChangeNotifier {
  UpdateProblemState _state = UpdateProblemState(
    problem: UpdateProblemModel(
      problemID: 0,
      title: "",
      generalDescription: "",
      inputDescription: "",
      outputDescription: "",
      note: "",
      tutorial: "",
      difficulty: Difficulty.Easy,
      tagIDs: [],
    ),
    isLoading: false,
  );

  UpdateProblemState get state => _state;
  ProblemApiService problemApiService;

  UpdateProblemViewModel({required this.problemApiService});

  Future<void> updateProblem() async {
    try {
      _state = _state.copyWith(isLoading: true, clearError: true);
      notifyListeners();

      await problemApiService.updateProblem(_state.problem);
    } on DioException catch (e) {
      String error = getErrorFromDioException(e);

      _state = _state.copyWith(error: error);
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed updating problem:\n${e.toString()}',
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
    UpdateProblemModel? problem,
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