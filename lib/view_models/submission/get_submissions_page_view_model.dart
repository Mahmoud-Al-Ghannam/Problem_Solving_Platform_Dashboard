import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/helper_methods.dart';

import '../../constants.dart';
import '../../enums.dart';
import '../../models/page_model.dart';
import '../../models/submissions/short_submission_model.dart';
import '../../services/submission_api_service.dart';

class GetSubmissionsPageFilter {
  final int? userID;
  final int? problemID;
  final VisionScope? scope;

  const GetSubmissionsPageFilter({this.userID, this.problemID, this.scope});

  GetSubmissionsPageFilter copyWith({
    int? userID,
    bool clearUserID = false,
    int? problemID,
    bool clearProblemID = false,
    VisionScope? scope,
    bool clearScope = false,
  }) {
    return GetSubmissionsPageFilter(
      userID: clearUserID ? null : userID ?? this.userID,
      problemID: clearProblemID ? null : problemID ?? this.problemID,
      scope: clearScope ? null : scope ?? this.scope,
    );
  }

  bool equals(GetSubmissionsPageFilter f) {
    if (userID != f.userID) return false;
    if (problemID != f.problemID) return false;
    if (scope != f.scope) return false;

    return true;
  }
}

class GetSubmissionsPageState {
  final GetSubmissionsPageFilter filter;
  Map<int, PageModel<ShortSubmissionModel>> submissionsPages;
  final int currentPageNumber;
  final int pageSize;
  final bool isLoading;
  final String? error;

  GetSubmissionsPageState({
    this.pageSize = Constants.pageSize,
    this.filter = const GetSubmissionsPageFilter(),
    required this.submissionsPages,
    this.currentPageNumber = 1,
    this.isLoading = false,
    this.error,
  });

  GetSubmissionsPageState copyWith({
    int? pageSize,
    GetSubmissionsPageFilter? filter,
    Map<int, PageModel<ShortSubmissionModel>>? submissionsPages,
    int? currentPageNumber,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return GetSubmissionsPageState(
      error: (clearError ? null : error ?? this.error),
      currentPageNumber: currentPageNumber ?? this.currentPageNumber,
      pageSize: pageSize ?? this.pageSize,
      filter: filter ?? this.filter,
      submissionsPages: submissionsPages ?? this.submissionsPages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class GetSubmissionsPageViewModel extends ChangeNotifier {
  SubmissionApiService submissionApiService;
  GetSubmissionsPageState _state = GetSubmissionsPageState(
    submissionsPages: {},
  );

  GetSubmissionsPageState get state => _state;

  GetSubmissionsPageViewModel({required this.submissionApiService});

  Future<void> loadSubmissionsPage({
    bool withOldFilter = false,
    bool override = false,
    required int page,
    required int limit,
    int? userID,
    int? problemID,
    VisionScope? scope,
  }) async {
    try {
      if (!withOldFilter) {
        GetSubmissionsPageFilter newFilter = GetSubmissionsPageFilter(
          userID: userID,
          problemID: problemID,
          scope: scope,
        );

        if (!state.filter.equals(newFilter)) {
          _state = _state.copyWith(filter: newFilter);
          return await refreshAllPages();
        }
      }

      _state = _state.copyWith(clearError: true, isLoading: true);
      notifyListeners();

      if (state.submissionsPages.containsKey(page) && !override) {
        _state = _state.copyWith(currentPageNumber: page);
        notifyListeners();
        return Future.value();
      }

      state.submissionsPages[page] = await submissionApiService
          .getAllSubmissions(
            page: page,
            limit: limit,
            userID: userID,
            problemID: problemID,
            scope: scope,
          );
      _state = _state.copyWith(currentPageNumber: page);
    } on DioException catch (e) {
      _state = _state.copyWith(
        error: 'Failed Load Submissions Page:\n${getErrorFromDioException(e)}',
      );
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed Load Submissions Page:\n${e.toString()}',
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
      currentPageNumber: 1,
      submissionsPages: {},
      filter: GetSubmissionsPageFilter(),
    );
    notifyListeners();
  }

  Future<void> refreshAllPages() async {
    _state = _state.copyWith(submissionsPages: {}, currentPageNumber: 1);
    await loadSubmissionsPage(
      page: _state.currentPageNumber,
      limit: _state.pageSize,
      userID: _state.filter.userID,
      problemID: _state.filter.problemID,
      scope: _state.filter.scope,
    );
  }

  Future<void> refreshPage(int page) async {
    if (_state.submissionsPages.containsKey(page)) {
      _state = _state.copyWith(
        submissionsPages: _state.submissionsPages..remove(page),
      );
    }

    await loadSubmissionsPage(
      page: page,
      limit: _state.pageSize,
      userID: _state.filter.userID,
      problemID: _state.filter.problemID,
      scope: _state.filter.scope,
    );
  }

  void resetError() {
    _state = _state.copyWith(clearError: true, isLoading: false);
    notifyListeners();
  }
}
