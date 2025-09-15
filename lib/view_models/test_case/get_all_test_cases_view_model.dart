import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/models/page_model.dart';
import 'package:problem_solving_dashboard/models/problems/short_problem_model.dart';
import 'package:problem_solving_dashboard/models/test_cases/test_case_model.dart';
import 'package:problem_solving_dashboard/services/problem_api_service.dart';
import 'package:problem_solving_dashboard/services/test_case_api_service.dart';
import '../../constants.dart';
import '../../enums.dart';

class GetAllTestCasesFilter {
  final int problemID;
  final bool? isPublic;
  final bool? isSample;

  const GetAllTestCasesFilter(
      {required this.problemID, this.isSample, this.isPublic});

  GetAllTestCasesFilter copyWith({
    int? problemID,
    bool? isPublic,
    bool clearIsPublic = false,
    bool? isSample,
    bool clearIsSample = false,
  }) {
    return GetAllTestCasesFilter(
        problemID: problemID ?? this.problemID,
        isSample: clearIsSample ? null : isSample ?? this.isSample,
        isPublic: clearIsPublic ? null : isPublic ?? this.isPublic);
  }

  bool equals(GetAllTestCasesFilter f) {
    if (problemID != f.problemID) return false;
    if (isSample != f.isSample) return false;
    if (isPublic != f.isPublic) return false;

    return true;
  }
}

class GetAllTestCasesState {
  final GetAllTestCasesFilter filter;
  final List<TestCaseModel> testCases;
  final bool isLoading;
  final String? error;

  GetAllTestCasesState({
    this.filter = const GetAllTestCasesFilter(problemID: -1),
    required this.testCases,
    this.isLoading = false,
    this.error,
  });

  GetAllTestCasesState copyWith({
    GetAllTestCasesFilter? filter,
    List<TestCaseModel>? testCases,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return GetAllTestCasesState(
      error: (clearError ? null : error ?? this.error),
      filter: filter ?? this.filter,
      testCases: testCases ?? this.testCases,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class GetAllTestCasesViewModel extends ChangeNotifier {
  TestCaseApiService testCaseApiService;
  GetAllTestCasesState _state = GetAllTestCasesState(testCases: []);

  GetAllTestCasesState get state => _state;

  GetAllTestCasesViewModel({required this.testCaseApiService});

  Future<void> getAllTestCases({
    bool withOldFilter = false,
    required int problemID,
    bool? isPublic,
    bool? isSample,
  }) async {
    try {
      _state = _state.copyWith(clearError: true, isLoading: true);
      notifyListeners();

      if (withOldFilter && _state.testCases.isNotEmpty) return Future.value();

      if (!withOldFilter) {
        GetAllTestCasesFilter newFilter = GetAllTestCasesFilter(
            problemID: problemID, isPublic: isPublic, isSample: isSample);

        if (state.filter.equals(newFilter)) {
          if (_state.testCases.isNotEmpty) return Future.value();
        } else {
          _state = _state.copyWith(filter: newFilter);
        }
      }

      _state = _state.copyWith(
          testCases: await testCaseApiService.getAllTestCases(
              problemID: problemID, isSample: isSample, isPublic: isPublic));
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed Load Test Cases:\n${e.toString()}',
      );
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }

  void reset() {
    _state = _state.copyWith(
      isLoading: false,
      clearError: true,
      testCases: [],
      filter: GetAllTestCasesFilter(problemID: -1),
    );
    notifyListeners();
  }

  void resetError() {
    _state = _state.copyWith(clearError: true, isLoading: false);
    notifyListeners();
  }
}
