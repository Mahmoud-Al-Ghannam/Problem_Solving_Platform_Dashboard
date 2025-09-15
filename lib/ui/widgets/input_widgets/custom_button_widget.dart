import 'package:flutter/material.dart';

class CustomButtonWidget extends StatefulWidget {
  final double? width, height;
  final void Function()? onTap;
  final String text;
  final IconData? suffixIcon, prefixIcon;
  Color? textColor, textColorOnHover;
  Color? backgroundColor, backgroundColorOnHover;
  final bool inAsyncCall;

  CustomButtonWidget({
    super.key,
    this.width,
    this.height,
    this.onTap,
    required this.text,
    this.suffixIcon,
    this.prefixIcon,
    this.textColor,
    this.textColorOnHover,
    this.backgroundColor,
    this.backgroundColorOnHover,
    this.inAsyncCall = false,
  });

  @override
  State<CustomButtonWidget> createState() => _CustomButtonWidgetState();
}

class _CustomButtonWidgetState extends State<CustomButtonWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    widget.backgroundColor ??= Colors.white;
    widget.textColor ??= Colors.blue;
    widget.backgroundColorOnHover ??= Colors.blue.shade600;
    widget.textColorOnHover ??= Colors.white;

    return InkWell(
      onTap: widget.inAsyncCall ? null : widget.onTap,
      onHover: (hovering) => setState(() => _isHovered = hovering),
      child: Container(
        height: widget.height,
        width: widget.width,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color:
              _isHovered
                  ? widget.backgroundColorOnHover
                  : widget.backgroundColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Center(
          child: Row(
            children: [
              if (widget.prefixIcon != null) ...[
                Icon(
                  widget.prefixIcon!,
                  color:
                      !_isHovered
                          ? widget.backgroundColorOnHover
                          : widget.backgroundColor,
                ),
                SizedBox(width: 8),
              ],

              Expanded(
                child: Text(
                  widget.inAsyncCall ? "Progress ..." : widget.text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color:
                        _isHovered ? widget.textColorOnHover : widget.textColor,
                  ),
                ),
              ),
              if (widget.suffixIcon != null) ...[
                SizedBox(width: 8),
                Icon(
                  widget.suffixIcon!,
                  color:
                      !_isHovered
                          ? widget.backgroundColorOnHover
                          : widget.backgroundColor,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
