import 'package:flutter/material.dart';
import 'package:problem_solving_dashboard/models/test_cases/test_case_model.dart';

class TestCaseCardWidget extends StatelessWidget {
  final TestCaseModel testCase;

  const TestCaseCardWidget({super.key, required this.testCase});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with ID and status badges
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Test Case #${testCase.testCaseID}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    if (testCase.isPublic)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.green),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.public, size: 14, color: Colors.green),
                            SizedBox(width: 4),
                            Text(
                              'Public',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.green[800],
                              ),
                            ),
                          ],
                        ),
                      ),
                    SizedBox(width: 8),
                    if (testCase.isSample)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blue),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.description,
                                size: 14, color: Colors.blue),
                            SizedBox(width: 4),
                            Text(
                              'Sample',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.blue[800],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 8),
            ExpansionTile(
              title: Text(
                'Input:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: SelectableText(
                    testCase.input,
                    style: const TextStyle(fontFamily: 'Monospace'),
                  ),
                )
              ],
            ),

            const SizedBox(height: 8),
            ExpansionTile(
              title: Text(
                'Output:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: SelectableText(
                    testCase.output,
                    style: const TextStyle(fontFamily: 'Monospace'),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
