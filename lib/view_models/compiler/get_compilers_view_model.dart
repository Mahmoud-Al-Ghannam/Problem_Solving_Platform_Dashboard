import 'package:flutter/widgets.dart';
import 'package:problem_solving_dashboard/models/compilers/compiler_model.dart';
import 'package:problem_solving_dashboard/services/compiler_api_service.dart';

class GetCompilersState {
  final bool isLoading;
  final String? error;
  final List<CompilerModel> compilers;

  const GetCompilersState({
    this.isLoading = false,
    this.error,
    this.compilers = const [],
  });

  GetCompilersState copyWith({
    bool? isLoading,
    String? error,
    bool clearError = false,
    List<CompilerModel>? compilers,
  }) {
    return GetCompilersState(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
      compilers: compilers ?? this.compilers
    );
  }
}

class GetCompilersViewModel extends ChangeNotifier {
  CompilerApiService compilerApiService;
  GetCompilersState _state = GetCompilersState();
  GetCompilersState get state => _state;

  GetCompilersViewModel ({required this.compilerApiService});

  Future<void> loadCompilers () async {
    try {
      _state = _state.copyWith(clearError: true, isLoading: true);
      notifyListeners();

      if (_state.compilers.isNotEmpty) {
        return Future.value();
      }

      _state = _state.copyWith(compilers: await compilerApiService.getCompilers());
      notifyListeners();
    } catch (e) {
      _state = _state.copyWith(
        error: 'Failed Load Compilers:\n${e.toString()}',
      );
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }
}
