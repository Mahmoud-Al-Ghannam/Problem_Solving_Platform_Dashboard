import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomSearchTextField extends StatelessWidget {
  final double? width, height;
  final TextInputType? keyboardType;
  final TextEditingController controller;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final void Function()? onCleared;
  final String? hint, label;

  const CustomSearchTextField({
    super.key,
    required this.controller,
    this.onChanged,
    this.hint,
    this.onSubmitted,
    this.label,
    this.onCleared,
    this.width,
    this.height,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: TextField(
        keyboardType: keyboardType,
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        decoration: InputDecoration(
          hintText: hint,
          labelText: label,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              controller.clear();
              onCleared?.call();
            },
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          filled: true,
          fillColor: Colors.grey[100],
        ),
      ),
    );
  }
}
