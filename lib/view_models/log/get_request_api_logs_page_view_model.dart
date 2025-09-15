import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/models/logs/request_api_log_model.dart';
import 'package:problem_solving_dashboard/models/page_model.dart';
import 'package:problem_solving_dashboard/models/problems/short_problem_model.dart';
import 'package:problem_solving_dashboard/services/log_api_service.dart';
import 'package:problem_solving_dashboard/services/problem_api_service.dart';
import '../../constants.dart';
import '../../enums.dart';

class GetRequestApiLogsPageFilter {
  final int? statusCode;
  final String? requestType;
  final String? username;
  final String? endpoint;

  const GetRequestApiLogsPageFilter({
    this.statusCode,
    this.requestType,
    this.username,
    this.endpoint,
  });

  GetRequestApiLogsPageFilter copyWith({
    int? statusCode,
    bool clearStatusCode = false,
    String? requestType,
    bool clearRequestType = false,
    String? username,
    bool clearUsername = false,
    String? endpoint,
    bool clearEndpoint = false,
  }) {
    return GetRequestApiLogsPageFilter(
      statusCode: clearStatusCode ? null : statusCode ?? this.statusCode,
      requestType: clearRequestType ? null : requestType ?? this.requestType,
      username: clearUsername ? null : username ?? this.username,
      endpoint: clearEndpoint ? null : endpoint ?? this.endpoint,
    );
  }

  bool equals(GetRequestApiLogsPageFilter f) {
    if (statusCode != f.statusCode) return false;
    if (requestType != f.requestType) return false;
    if (username != f.username) return false;
    if (endpoint != f.endpoint) return false;

    return true;
  }
}

class GetRequestApiLogsPageState {
  final GetRequestApiLogsPageFilter filter;
  Map<int, PageModel<RequestApiLogModel>> requestApiLogPages;
  final int currentPageNumber;
  final int pageSize;
  final bool isLoading;
  final String? error;

  GetRequestApiLogsPageState({
    this.pageSize = Constants.pageSize,
    this.filter = const GetRequestApiLogsPageFilter(),
    required this.requestApiLogPages,
    this.currentPageNumber = 1,
    this.isLoading = false,
    this.error,
  });

  GetRequestApiLogsPageState copyWith({
    int? pageSize,
    GetRequestApiLogsPageFilter? filter,
    Map<int, PageModel<RequestApiLogModel>>? requestApiLogPages,
    int? currentPageNumber,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return GetRequestApiLogsPageState(
      error: (clearError ? null : error ?? this.error),
      currentPageNumber: currentPageNumber ?? this.currentPageNumber,
      pageSize: pageSize ?? this.pageSize,
      filter: filter ?? this.filter,
      requestApiLogPages: requestApiLogPages ?? this.requestApiLogPages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class GetRequestApiLogsPageViewModel extends ChangeNotifier {
  LogApiService logApiService;
  GetRequestApiLogsPageState _state = GetRequestApiLogsPageState(
    requestApiLogPages: {},
  );

  GetRequestApiLogsPageState get state => _state;

  GetRequestApiLogsPageViewModel({required this.logApiService});

  Future<void> loadRequestApiLogsPage({
    bool withOldFilter = false,
    bool override = false,
    required int page,
    required int limit,
    int? statusCode,
    String? requestType,
    String? username,
    String? endpoint,
  }) async {
    try {
      if (!withOldFilter) {
        GetRequestApiLogsPageFilter newFilter = GetRequestApiLogsPageFilter(
          statusCode: statusCode,
          username: username,
          endpoint: endpoint,
          requestType: requestType,
        );

        if (!state.filter.equals(newFilter)) {
          _state = _state.copyWith(filter: newFilter);
          return await refreshAllPages();
        }
      }

      _state = _state.copyWith(clearError: true, isLoading: true);
      notifyListeners();

      if (state.requestApiLogPages.containsKey(page) && !override) {
        _state = _state.copyWith(currentPageNumber: page);
        notifyListeners();
        return Future.value();
      }

      state.requestApiLogPages[page] = await logApiService.getAllRequestApiLogs(
        page: page,
        limit: limit,
        statusCode: statusCode,
        username: username,
        endpoint: endpoint,
        requestType: requestType,
      );
      _state = _state.copyWith(currentPageNumber: page);
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed Load Request Api Logs Page:\n${e.toString()}',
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
      requestApiLogPages: {},
      filter: GetRequestApiLogsPageFilter(),
    );
    notifyListeners();
  }

  Future<void> refreshAllPages() async {
    _state = _state.copyWith(requestApiLogPages: {}, currentPageNumber: 1);
    await loadRequestApiLogsPage(
      page: _state.currentPageNumber,
      limit: _state.pageSize,
      statusCode: _state.filter.statusCode,
      username: _state.filter.username,
      endpoint: _state.filter.endpoint,
      requestType: _state.filter.requestType,
    );
  }

  Future<void> refreshPage(int page) async {
    if (_state.requestApiLogPages.containsKey(page)) {
      _state = _state.copyWith(
        requestApiLogPages: _state.requestApiLogPages..remove(page),
      );
    }

    await loadRequestApiLogsPage(
      page: page,
      limit: _state.pageSize,
      statusCode: _state.filter.statusCode,
      username: _state.filter.username,
      endpoint: _state.filter.endpoint,
      requestType: _state.filter.requestType,
    );
  }

  void resetError() {
    _state = _state.copyWith(clearError: true, isLoading: false);
    notifyListeners();
  }
}
