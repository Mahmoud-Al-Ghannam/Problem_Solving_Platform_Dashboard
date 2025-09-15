import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget>? actions;

  const CustomCard({
    super.key,
    required this.title,
    required this.child,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.blue,
                  ),
                ),
                if (actions != null) ...[Spacer(), ...actions!],
              ],
            ),
            SizedBox(height: 8),
            Divider(height: 5, color: Colors.blue),
            SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}
