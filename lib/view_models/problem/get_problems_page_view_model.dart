import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/models/page_model.dart';
import 'package:problem_solving_dashboard/models/problems/short_problem_model.dart';
import 'package:problem_solving_dashboard/services/problem_api_service.dart';
import '../../constants.dart';
import '../../enums.dart';

class GetProblemsPageFilter {
  final String? title;
  final Difficulty? difficulty;
  final int? createdBy;
  final bool? isSystemProblem;
  final DateTime? createdAt;
  final bool? isDeleted;
  final String? tags;
  final int? tryingStatusForUser;
  final TryingStatusOfProblem? tryingStatus;

  const GetProblemsPageFilter({
    this.difficulty,
    this.createdBy,
    this.isSystemProblem,
    this.createdAt,
    this.isDeleted,
    this.tags,
    this.tryingStatusForUser,
    this.tryingStatus,
    this.title,
  });

  GetProblemsPageFilter copyWith({
    String? title,
    bool clearTitle = false,
    Difficulty? difficulty,
    bool clearDifficulty = false,
    int? createdBy,
    bool clearCreatedBy = false,
    bool? isSystemProblem,
    bool clearIsSystemProblem = false,
    DateTime? createdAt,
    bool clearCreatedAt = false,
    bool? isDeleted,
    bool clearIsDeleted = false,
    String? tags,
    bool clearTags = false,
    int? tryingStatusForUser,
    bool clearTryingStatusForUser = false,
    TryingStatusOfProblem? tryingStatus,
    bool clearTryingStatus = false,
  }) {
    return GetProblemsPageFilter(
      title: clearTitle ? null : title ?? this.title,
      createdAt: clearCreatedAt ? null : createdAt ?? this.createdAt,
      difficulty: clearDifficulty ? null : difficulty ?? this.difficulty,
      tags: clearTags ? null : tags ?? this.tags,
      tryingStatus:
          clearTryingStatus ? null : tryingStatus ?? this.tryingStatus,
      tryingStatusForUser:
          clearTryingStatusForUser
              ? null
              : tryingStatusForUser ?? this.tryingStatusForUser,
      isDeleted: clearIsDeleted ? null : isDeleted ?? this.isDeleted,
      isSystemProblem:
          clearIsSystemProblem ? null : isSystemProblem ?? this.isSystemProblem,
      createdBy: clearCreatedBy ? null : createdBy ?? this.createdBy,
    );
  }

  bool equals(GetProblemsPageFilter f) {
    if (title != f.title) return false;
    if (createdAt != f.createdAt) return false;
    if (difficulty != f.difficulty) return false;
    if (tags != f.tags) return false;
    if (tryingStatus != f.tryingStatus) return false;
    if (tryingStatusForUser != f.tryingStatusForUser) return false;
    if (isDeleted != f.isDeleted) return false;
    if (isSystemProblem != f.isSystemProblem) return false;
    if (createdBy != f.createdBy) return false;

    return true;
  }
}

class GetProblemsPageState {
  final GetProblemsPageFilter filter;
  Map<int, PageModel<ShortProblemModel>> problemsPages;
  final int currentPageNumber;
  final int pageSize;
  final bool isLoading;
  final String? error;

  GetProblemsPageState({
    this.pageSize = Constants.pageSize,
    this.filter = const GetProblemsPageFilter(),
    required this.problemsPages,
    this.currentPageNumber = 1,
    this.isLoading = false,
    this.error,
  });

  GetProblemsPageState copyWith({
    int? pageSize,
    GetProblemsPageFilter? filter,
    Map<int, PageModel<ShortProblemModel>>? problemsPages,
    int? currentPageNumber,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return GetProblemsPageState(
      error: (clearError ? null : error ?? this.error),
      currentPageNumber: currentPageNumber ?? this.currentPageNumber,
      pageSize: pageSize ?? this.pageSize,
      filter: filter ?? this.filter,
      problemsPages: problemsPages ?? this.problemsPages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class GetProblemsPageViewModel extends ChangeNotifier {
  ProblemApiService problemApiService;
  GetProblemsPageState _state = GetProblemsPageState(problemsPages: {});

  GetProblemsPageState get state => _state;

  GetProblemsPageViewModel({required this.problemApiService});

  Future<void> loadProblemsPage({
    bool withOldFilter = false,
    bool override = false,
    required int page,
    required int limit,
    String? title,
    Difficulty? difficulty,
    int? createdBy,
    bool? isSystemProblem,
    DateTime? createdAt,
    bool? isDeleted,
    String? tags,
    int? tryingStatusForUser,
    TryingStatusOfProblem? tryingStatus,
  }) async {
    try {
      if (!withOldFilter) {
        GetProblemsPageFilter newFilter = GetProblemsPageFilter(
          title: title,
          difficulty: difficulty,
          createdBy: createdBy,
          isSystemProblem: isSystemProblem,
          createdAt: createdAt,
          isDeleted: isDeleted,
          tags: tags,
          tryingStatusForUser: tryingStatusForUser,
          tryingStatus: tryingStatus,
        );

        if (!state.filter.equals(newFilter)) {
          _state = _state.copyWith(filter: newFilter);
          return await refreshAllPages();
        }
      }

      _state = _state.copyWith(clearError: true, isLoading: true);
      notifyListeners();

      if (state.problemsPages.containsKey(page) && !override) {
        _state = _state.copyWith(currentPageNumber: page);
        notifyListeners();
        return Future.value();
      }

      state.problemsPages[page] = await problemApiService.getAllProblem(
        page: page,
        limit: limit,
        title: title,
        difficulty: difficulty,
        createdBy: createdBy,
        createdAt: createdAt,
        isSystemProblem: isSystemProblem,
        isDeleted: isDeleted,
        tags: tags,
        tryingStatusForUser: tryingStatusForUser,
        tryingStatus: tryingStatus,
      );
      _state = _state.copyWith(currentPageNumber: page);
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed Load Problems Page:\n${e.toString()}',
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
      problemsPages: {},
      filter: GetProblemsPageFilter(),
    );
    notifyListeners();
  }

  Future<void> refreshAllPages() async {
    _state = _state.copyWith(problemsPages: {}, currentPageNumber: 1);
    await loadProblemsPage(
      page: _state.currentPageNumber,
      limit: _state.pageSize,
      title: _state.filter.title,
      createdBy: _state.filter.createdBy,
      isSystemProblem: _state.filter.isSystemProblem,
      isDeleted: _state.filter.isDeleted,
      tryingStatusForUser: _state.filter.tryingStatusForUser,
      tryingStatus: _state.filter.tryingStatus,
      tags: _state.filter.tags,
      difficulty: _state.filter.difficulty,
      createdAt: _state.filter.createdAt,
    );
  }

  Future<void> refreshPage(int page) async {
    if (_state.problemsPages.containsKey(page)) {
      _state = _state.copyWith(
        problemsPages: _state.problemsPages..remove(page),
      );
    }

    await loadProblemsPage(
      page: page,
      limit: _state.pageSize,
      title: _state.filter.title,
      createdBy: _state.filter.createdBy,
      isSystemProblem: _state.filter.isSystemProblem,
      isDeleted: _state.filter.isDeleted,
      tryingStatusForUser: _state.filter.tryingStatusForUser,
      tryingStatus: _state.filter.tryingStatus,
      tags: _state.filter.tags,
      difficulty: _state.filter.difficulty,
      createdAt: _state.filter.createdAt,
    );
  }

  void resetError() {
    _state = _state.copyWith(clearError: true, isLoading: false);
    notifyListeners();
  }
}
