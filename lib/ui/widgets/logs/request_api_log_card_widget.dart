import 'package:flutter/material.dart';

import '../../../models/logs/request_api_log_model.dart';

class RequestApiLogCardWidget extends StatelessWidget {
  final RequestApiLogModel log;

  const RequestApiLogCardWidget({Key? key, required this.log})
    : super(key: key);

  Color _getStatusColor(int statusCode) {
    if (statusCode >= 200 && statusCode < 300) return Colors.green;
    if (statusCode >= 300 && statusCode < 400) return Colors.blue;
    if (statusCode >= 400 && statusCode < 500) return Colors.orange;
    return Colors.red;
  }

  Color _getRequestTypeColor(String requestType) {
    switch (requestType.toUpperCase()) {
      case 'GET':
        return Colors.blue;
      case 'POST':
        return Colors.green;
      case 'PUT':
        return Colors.orange;
      case 'DELETE':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(
                    log.requestType,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  backgroundColor: _getRequestTypeColor(log.requestType),
                ),
                Chip(
                  label: Text(
                    '${log.statusCode}',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  backgroundColor: _getStatusColor(log.statusCode),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Endpoint
            Text(
              log.endpoint,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey[800],
              ),
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 8),

            // User Info
            if (log.username != null) ...[
              Text(
                'User: ${log.username}',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 4),
            ],

            // Processing Time
            Text(
              'Processing Time: ${log.processingTimeMS}ms',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),

            const SizedBox(height: 8),

            // Timestamp
            Text(
              'Time: ${log.createdAt.toString().substring(0, 19)}',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),

            const SizedBox(height: 12),

            // Expandable Sections
            ExpansionTile(
              title: Text(
                'Request Headers',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[700],
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SelectableText(
                    log.requestHeaders,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),

            if (log.requestBody != null) ...[
              ExpansionTile(
                title: Text(
                  'Request Body',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[700],
                  ),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SelectableText(
                      log.requestBody!,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],

            ExpansionTile(
              title: Text(
                'Response Headers',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[700],
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SelectableText(
                    log.responseHeaders,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),

            if (log.responseBody != null) ...[
              ExpansionTile(
                title: Text(
                  'Response Body',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SelectableText(
                      log.responseBody!,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
