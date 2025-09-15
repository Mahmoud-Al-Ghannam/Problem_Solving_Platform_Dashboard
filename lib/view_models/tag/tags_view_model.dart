import 'package:flutter/cupertino.dart';
import 'package:problem_solving_dashboard/models/tags/tag_model.dart';
import 'package:problem_solving_dashboard/services/tag_api_service.dart';

enum ActionStatus { none, loading, adding, updating, deleting }

class TagsState {
  final List<TagModel> tags;
  final ActionStatus actionStatus;
  final String? error;

  TagsState({
    this.tags = const [],
    this.actionStatus = ActionStatus.none,
    this.error,
  });

  TagsState copyWith({
    List<TagModel>? tags,
    ActionStatus? actionStatus,
    String? error = '',
  }) {
    return TagsState(
      tags: tags ?? this.tags,
      actionStatus: actionStatus ?? this.actionStatus,
      error:
          (error == null
              ? null
              : error.isEmpty
              ? this.error
              : error),
    );
  }
}

class TagsViewModel extends ChangeNotifier {
  TagsState _state = TagsState();

  TagsState get state => _state;
  TagApiService tagApiService;

  TagsViewModel({required this.tagApiService});

  Future<void> loadTags() async {
    try {
      _state = _state.copyWith(error: null, actionStatus: ActionStatus.loading);
      notifyListeners();

      if (state.tags.isNotEmpty) return Future.value();

      _state = _state.copyWith(tags: await tagApiService.getAllTags());
    } catch (e) {
      _state = _state.copyWith(error: 'Failed Load Tags:\n${e.toString()}');
    } finally {
      _state = _state.copyWith(actionStatus: ActionStatus.none);
      notifyListeners();
    }

    return Future.value();
  }

  Future<void> addNewTag(String name) async {
    try {
      _state = _state.copyWith(error: null, actionStatus: ActionStatus.adding);
      notifyListeners();

      int tagID = await tagApiService.addNewTag(name);
      _state.tags.add(TagModel(tagID: tagID, name: name));
    } catch (e) {
      _state = _state.copyWith(error: 'Failed adding tag:\n${e.toString()}');
    } finally {
      _state = _state.copyWith(actionStatus: ActionStatus.none);
      notifyListeners();
    }

    return Future.value();
  }

  Future<void> deleteTag(int tagID) async {
    try {
      _state = _state.copyWith(
        error: null,
        actionStatus: ActionStatus.deleting,
      );
      notifyListeners();

      await tagApiService.deleteTag(tagID);
      _state.tags.removeWhere((t) => t.tagID == tagID);
    } catch (e) {
      _state = _state.copyWith(error: 'Failed deleting tag:\n${e.toString()}');
    } finally {
      _state = _state.copyWith(actionStatus: ActionStatus.none);
      notifyListeners();
    }

    return Future.value();
  }

  Future<void> updateTag(TagModel tag) async {
    try {
      _state = _state.copyWith(
        error: null,
        actionStatus: ActionStatus.updating,
      );
      notifyListeners();

      await tagApiService.updateTag(tag);
      int index = _state.tags.indexWhere((t) => t.tagID == tag.tagID);
      _state.tags[index] = _state.tags[index].copyWith(name: tag.name);
    } catch (e) {
      _state = _state.copyWith(error: 'Failed updating tag:\n${e.toString()}');
    } finally {
      _state = _state.copyWith(actionStatus: ActionStatus.none);
      notifyListeners();
    }

    return Future.value();
  }

  void resetError() {
    _state = _state.copyWith(error: null, actionStatus: ActionStatus.none);
    notifyListeners();
  }

  void reset() {
    _state = _state.copyWith(
      error: null,
      actionStatus: ActionStatus.none,
      tags: [],
    );
    notifyListeners();
  }

  Future<void> refresh() async {
    _state = _state.copyWith(tags: []);
    await loadTags();
  }
}
