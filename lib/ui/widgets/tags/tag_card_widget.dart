import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/models/tags/tag_model.dart';
import 'package:problem_solving_dashboard/ui//widgets/double_tap_editable_text_widget.dart';

class TagCardWidget extends StatelessWidget {
  final TagModel tag;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final void Function(TagModel tag)? onTap;
  final void Function(TagModel tag)? onDeleted;
  final void Function(TagModel tag)? onChanged;

  const TagCardWidget({
    super.key,
    required this.tag,
    this.onTap,
    this.onDeleted,
    this.onChanged,
    this.textStyle,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => {onTap?.call(tag)},
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.tag, size: 18, color: textStyle?.color),
              const SizedBox(width: 8),

              DoubleTapEditableTextWidget(
                text: tag.name,
                width: 200,
                style:
                    textStyle ??
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                onSubmitted:
                    (value) => onChanged?.call(
                      TagModel(tagID: tag.tagID, name: value),
                    ),
              ),

              if (onDeleted != null) ...[
                Spacer(),
                IconButton(
                  icon: Icon(Icons.close, size: 18, color: Colors.red),
                  onPressed: () => onDeleted?.call(tag),
                  splashRadius: 16,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
