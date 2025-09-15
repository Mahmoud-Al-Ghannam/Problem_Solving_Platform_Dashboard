import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';
import 'package:problem_solving_dashboard/models/problems/update_problem_model.dart';

import '../../enums.dart';
import '../../services/problem_api_service.dart';

class DeleteProblemProblemByIDState {
  final int problemID;
  final bool isLoading;
  final String? error;

  DeleteProblemProblemByIDState({
    required this.problemID,
    required this.isLoading,
    this.error,
  });

  DeleteProblemProblemByIDState copyWith({
    int? problemID,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return DeleteProblemProblemByIDState(
      error: (clearError ? null : error ?? this.error),
      isLoading: isLoading ?? this.isLoading,
      problemID: problemID ?? this.problemID,
    );
  }
}

class DeleteProblemProblemByIDViewModel extends ChangeNotifier {
  DeleteProblemProblemByIDState _state = DeleteProblemProblemByIDState(
    problemID: 0,
    isLoading: false,
  );

  DeleteProblemProblemByIDState get state => _state;
  ProblemApiService problemApiService;

  DeleteProblemProblemByIDViewModel({required this.problemApiService});

  Future<void> deleteProblem(int problemID) async {
    try {
      _state = _state.copyWith(
        isLoading: true,
        clearError: true,
        problemID: problemID,
      );
      notifyListeners();

      await problemApiService.deleteProblemByID(_state.problemID);
    } on DioException catch (e) {
      String error = getErrorFromDioException(e);

      _state = _state.copyWith(error: error);
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed deleting problem:\n${e.toString()}',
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
}
