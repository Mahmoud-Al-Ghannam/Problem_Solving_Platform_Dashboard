import 'package:flutter/material.dart';

class DoubleTapEditableTextWidget extends StatefulWidget {
  String text;
  final double? width;
  final TextStyle? style;
  final InputDecoration? decoration;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;

  DoubleTapEditableTextWidget({
    super.key,
    required this.text,
    this.style,
    this.decoration,
    this.onSubmitted,
    this.onChanged,
    this.width,
  });

  @override
  _DoubleTapEditableTextWidgetState createState() =>
      _DoubleTapEditableTextWidgetState();
}

class _DoubleTapEditableTextWidgetState
    extends State<DoubleTapEditableTextWidget> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.text);
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!_focusNode.hasFocus && _isEditing) {
      _exitEditingMode();
    }
  }

  void _enterEditingMode() {
    setState(() {
      _isEditing = true;
      _controller.text = widget.text;
    });
    _focusNode.requestFocus();
  }

  void _exitEditingMode() {
    setState(() => _isEditing = false);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      child:
          _isEditing && (widget.onChanged != null || widget.onSubmitted != null)
              ? TextField(
                controller: _controller,
                focusNode: _focusNode,
                decoration: widget.decoration,
                style: widget.style ?? _getDefaultTextStyle(),
                onSubmitted: (_) {
                  widget.text = _controller.text;
                  widget.onSubmitted?.call(_controller.text);
                  _exitEditingMode();
                },
                onChanged: widget.onChanged,
              )
              : Tooltip(
                message: widget.text,
                child: GestureDetector(
                  onDoubleTap: _enterEditingMode,
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    widget.text,
                    style: widget.style ?? _getDefaultTextStyle(),
                  ),
                ),
              ),
    );
  }

  TextStyle _getDefaultTextStyle() {
    return TextStyle(fontSize: 12);
  }
}
