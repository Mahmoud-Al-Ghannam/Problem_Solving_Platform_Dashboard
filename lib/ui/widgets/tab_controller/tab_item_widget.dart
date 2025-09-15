import 'package:flutter/material.dart';

class TabItemWidget extends StatelessWidget {
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final String text;
  final double? width, height;
  final void Function()? onPressed;

  const TabItemWidget({
    super.key,
    this.backgroundColor,
    required this.text,
    this.width,
    this.height,
    this.onPressed,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Container(
        padding: EdgeInsets.all(8),
        width: width,
        height: height,
        color: backgroundColor,
        child: Center(
          child: TextButton(
            onPressed: onPressed,
            child: Text(text, style: textStyle),
          ),
        ),
      ),
    );
  }
}
