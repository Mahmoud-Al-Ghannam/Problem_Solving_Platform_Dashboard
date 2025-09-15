import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/models/users/user_model.dart';
import '../../constants.dart';
import '../../models/page_model.dart';
import '../../services/user_api_service.dart';

class GetUsersPageFilter {
  final String? username;
  final bool? isActive;

  const GetUsersPageFilter({this.username, this.isActive});

  GetUsersPageFilter copyWith({
    String? username,
    bool? isActive,
    bool clearUsername = false,
    bool clearIsActive = false,
  }) {
    return GetUsersPageFilter(
      username: (clearUsername ? null : username ?? this.username),
      isActive: (clearIsActive ? null : isActive ?? this.isActive),
    );
  }

  bool equals(GetUsersPageFilter f) {
    if (username != f.username) return false;
    if (isActive != f.isActive) return false;
    return true;
  }
}

class GetUsersPageState {
  final GetUsersPageFilter filter;
  Map<int, PageModel<UserModel>> usersPages;
  final int currentPageNumber;
  final int pageSize;
  final bool isLoading;
  final String? error;

  GetUsersPageState({
    this.pageSize = Constants.pageSize,
    this.filter = const GetUsersPageFilter(),
    required this.usersPages,
    this.currentPageNumber = 1,
    this.isLoading = false,
    this.error,
  });

  GetUsersPageState copyWith({
    int? pageSize,
    GetUsersPageFilter? filter,
    Map<int, PageModel<UserModel>>? usersPages,
    int? currentPageNumber,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return GetUsersPageState(
      error: (clearError ? null : error ?? this.error),
      currentPageNumber: currentPageNumber ?? this.currentPageNumber,
      pageSize: pageSize ?? this.pageSize,
      filter: filter ?? this.filter,
      usersPages: usersPages ?? this.usersPages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class GetUsersPageViewModel extends ChangeNotifier {
  GetUsersPageState _state = GetUsersPageState(usersPages: {});

  GetUsersPageState get state => _state;
  UserApiService userApiService;

  GetUsersPageViewModel({required this.userApiService});

  Future<void> loadUsersPage({
    bool withOldFilter = false,
    bool override = false,
    required int page,
    required int limit,
    String? username,
    bool? isActive,
  }) async {
    try {
      if (!withOldFilter) {
        GetUsersPageFilter newFilter = GetUsersPageFilter(
          username: username,
          isActive: isActive,
        );
        if (!state.filter.equals(newFilter)) {
          _state = _state.copyWith(filter: newFilter);
          return await refreshAllPages();
        }
      }

      _state =
          _state.copyWith(clearError: true, isLoading: true, pageSize: limit);
      notifyListeners();

      if (state.usersPages.containsKey(page) && !override) {
        _state = _state.copyWith(currentPageNumber: page);
        notifyListeners();
        return Future.value();
      }
      _state.usersPages[page] = await userApiService.getAllUsers(
        limit: limit,
        page: page,
        isActive: isActive,
        username: username,
      );
      _state = _state.copyWith(currentPageNumber: page);
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed Load Users Page:\n${e.toString()}',
      );
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }

  void changeUser(
    bool Function(UserModel) where,
    UserModel Function(UserModel) mapTo,
  ) {
    _state = _state.copyWith(isLoading: true);
    notifyListeners();
    var usersPages = _state.usersPages;

    for (int key in usersPages.keys) {
      var users = usersPages[key]!.items;

      for (int i = 0; i < users.length; i++) {
        if (where(users[i])) {
          users[i] = mapTo(users[i]);
        }
      }

      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    _state = _state.copyWith(usersPages: usersPages);
  }

  void reset() {
    _state = _state.copyWith(
      isLoading: false,
      clearError: true,
      currentPageNumber: 1,
      usersPages: {},
      filter: GetUsersPageFilter(),
    );
    notifyListeners();
  }

  Future<void> refreshAllPages() async {
    _state = _state.copyWith(usersPages: {}, currentPageNumber: 1);
    await loadUsersPage(
      page: _state.currentPageNumber,
      limit: _state.pageSize,
      username: _state.filter.username,
      isActive: _state.filter.isActive,
    );
  }

  Future<void> refreshPage(int page) async {
    if (_state.usersPages.containsKey(page)) {
      _state = _state.copyWith(usersPages: _state.usersPages..remove(page));
    }

    await loadUsersPage(
      page: page,
      limit: _state.pageSize,
      username: _state.filter.username,
      isActive: _state.filter.isActive,
    );
  }

  void resetError() {
    _state = _state.copyWith(clearError: true, isLoading: false);
    notifyListeners();
  }
}
