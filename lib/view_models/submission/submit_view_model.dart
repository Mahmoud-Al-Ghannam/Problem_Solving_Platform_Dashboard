import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/enums.dart';
import 'package:problem_solving_dashboard/models/submissions/submit_model.dart';
import 'package:problem_solving_dashboard/services/submission_api_service.dart';

class SubmitState {
  final bool isLoading;
  final String? error;
  final int? submissionID;
  final SubmitModel submitModel;

  const SubmitState({
    this.isLoading = false,
    this.error,
    this.submissionID,
    this.submitModel = const SubmitModel(
      compilerName: "",
      code: "",
      problemID: 0,
      visionScope: VisionScope.all,
    ),
  });

  SubmitState copyWith({
    bool? isLoading,
    String? error,
    bool clearError = false,
    int? submissionID,
    bool clearSubmissionID = false,
    SubmitModel? submitModel,
  }) {
    return SubmitState(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
      submissionID:
          clearSubmissionID ? null : submissionID ?? this.submissionID,
      submitModel: submitModel ?? this.submitModel,
    );
  }
}

class SubmitViewModel extends ChangeNotifier {
  SubmissionApiService submissionApiService;
  SubmitState _state = SubmitState();

  SubmitState get state => _state;

  SubmitViewModel({required this.submissionApiService});

  Future<void> submit(SubmitModel submitModel) async {
    try {
      _state = _state.copyWith(isLoading: true, clearError: true);
      notifyListeners();

      int submissionID = await submissionApiService.submit(submitModel);
      _state = _state.copyWith(submissionID: submissionID);
    } on DioException catch (e) {

      _state = _state.copyWith(error: "Failed Submit: \n${e.response!.data}");
    }
    catch (e) {
      _state = _state.copyWith(error: "Failed Submit: \n${e.toString()}");
    } finally {
      _state = _state.copyWith(isLoading: false);
      notifyListeners();
    }

    return Future.value();
  }

  void changeState({
    bool? isLoading,
    String? error,
    bool clearError = false,
    int? submissionID,
    bool clearSubmissionID = false,
    SubmitModel? submitModel,
  }) {
    _state = _state.copyWith(
      isLoading: isLoading,
      error: error,
      clearError: clearError,
      submissionID: submissionID,
      clearSubmissionID: clearSubmissionID,
      submitModel: submitModel,
    );
    notifyListeners();
  }
}
