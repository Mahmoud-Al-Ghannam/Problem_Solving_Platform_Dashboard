import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/models/tags/tag_model.dart';
import 'package:problem_solving_dashboard/ui/widgets/tags/tag_card_widget.dart';

class TagsListWidget extends StatelessWidget {
  final void Function(TagModel tag)? onTagItemDeleted;
  final void Function(TagModel tag)? onTagItemChanged;
  final List<TagModel> tags;

  const TagsListWidget({
    super.key,
    this.onTagItemDeleted,
    this.onTagItemChanged,
    required this.tags,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          children: List<Widget>.generate(tags.length, (index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
              child: SizedBox(
                width: 300,
                child: TagCardWidget(
                  tag: tags[index],
                  onChanged: onTagItemChanged,
                  onDeleted: onTagItemDeleted,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
