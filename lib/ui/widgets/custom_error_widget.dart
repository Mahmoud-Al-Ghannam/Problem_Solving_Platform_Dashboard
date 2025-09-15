import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/ui/widgets/input_widgets/custom_button_widget.dart';

class CustomErrorWidget extends StatelessWidget {
  final String title, content;
  final void Function()? onRetryTap;
  final void Function()? onCancelTap;

  const CustomErrorWidget({
    super.key,
    this.onRetryTap,
    this.onCancelTap,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.error, color: Colors.red),
                  ],
                ),
                SizedBox(height: 8),
                Text(content),
                SizedBox(height: 8),
                IntrinsicWidth(
                  child: Row(
                    children: [
                      if (onRetryTap != null) ...[
                        Expanded(
                          child: CustomButtonWidget(
                            text: "Retry",
                            onTap: onRetryTap,
                          ),
                        ),
                        SizedBox(width: 16),
                      ],
                      if (onCancelTap != null)
                        Expanded(
                          child: CustomButtonWidget(
                            text: "Cancel",
                            onTap: onCancelTap,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
