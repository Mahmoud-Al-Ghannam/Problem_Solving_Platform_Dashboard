import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/models/tags/tag_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_card.dart';
import 'package:problem_solving_dashboard/ui/widgets/custom_progress_indicator.dart';
import 'package:problem_solving_dashboard/ui/widgets/tags/tags_list_widget.dart';
import 'package:problem_solving_dashboard/view_models/tag/tags_view_model.dart';
import 'package:provider/provider.dart';

import '../../../helper_methods.dart';
import '../../widgets/custom_error_widget.dart';
import '../../widgets/input_widgets/custom_text_field_widget.dart';

class TagsView extends StatefulWidget {
  const TagsView({super.key});

  @override
  State<TagsView> createState() => _TagsViewState();
}

class _TagsViewState extends State<TagsView> {
  List<TagModel> tags = [];
  late final TagsViewModel readTagsViewModel;

  @override
  void initState() {
    super.initState();
    readTagsViewModel = context.read<TagsViewModel>();
    readTagsViewModel.loadTags();
  }

  @override
  Widget build(BuildContext context) {
    final TagsViewModel watchTagsViewModel = context.watch<TagsViewModel>();

    if (watchTagsViewModel.state.error != null) {
      return CustomErrorWidget(
        title: "Error",
        content: watchTagsViewModel.state.error.toString(),
        onCancelTap: () {
          readTagsViewModel.resetError();
        },
      );
    }

    if (watchTagsViewModel.state.actionStatus == ActionStatus.none) {
      tags = watchTagsViewModel.state.tags;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Tags Management",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            _buildAddNewTagRow(),
            IconButton(
              onPressed: _onRefreshTagsPressed,
              icon: IntrinsicWidth(
                child: Row(
                  children: [
                    Text("Refresh"),
                    SizedBox(width: 8),
                    Icon(Icons.refresh),
                  ],
                ),
              ),
            ),
            Expanded(
              child: CustomCard(
                title: "Tag List",
                child: Expanded(
                  child:
                      watchTagsViewModel.state.actionStatus != ActionStatus.none
                          ? SizedBox(
                            width: double.infinity,
                            child: CustomProgressIndicator(
                              text: actionStatusToString(
                                ActionStatus.loading,
                              ),
                            ),
                          )
                          : TagsListWidget(
                            tags: tags,
                            onTagItemChanged: (tag) async {
                              await readTagsViewModel.updateTag(tag);
                            },
                            onTagItemDeleted: (tag) async {
                              await tagCardOnDeleted(context, tag);
                            },
                          ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> tagCardOnDeleted(BuildContext context, TagModel tag) async {
    await showConfirmDialog(
      context: context,
      title: Text("Confirm"),
      content: Text("Are you sure you want to delete the tag (${tag.name})"),
      onConfirm: () async {
        await readTagsViewModel.deleteTag(tag.tagID);
      },
    );
  }

  Widget _buildAddNewTagRow() {
    final TextEditingController tagController = TextEditingController();
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: CustomTextFieldWidget(
              controller: tagController,
              hint: "Enter a new tag",
              onSubmitted: (tagName) async {
                await readTagsViewModel.addNewTag(tagName);
              },
            ),
          ),
        ],
      ),
    );
  }

  String actionStatusToString(ActionStatus actionStatus) {
    switch (actionStatus) {
      case ActionStatus.none:
        return "";
      case ActionStatus.loading:
        return "Loading tags ...";
      case ActionStatus.adding:
        return "Adding new tag ...";
      case ActionStatus.updating:
        return "Updating tag ...";
      case ActionStatus.deleting:
        return "Deleting tag ...";
    }
  }

  Future<void> _onRefreshTagsPressed() async {
    await readTagsViewModel.refresh();
  }
}
