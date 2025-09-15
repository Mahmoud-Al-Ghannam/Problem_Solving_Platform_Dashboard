class RequestApiLogModel {
  final int requestApiLogID;
  final int? userID;
  final String? username;
  final String endpoint;
  final String requestType;
  final String? requestBody;
  final String requestHeaders;
  final String? responseBody;
  final String responseHeaders;
  final int statusCode;
  final int processingTimeMS;
  final DateTime createdAt;

  RequestApiLogModel({
    required this.requestApiLogID,
    this.userID,
    this.username,
    required this.endpoint,
    required this.requestType,
    this.requestBody,
    required this.requestHeaders,
    this.responseBody,
    required this.responseHeaders,
    required this.statusCode,
    required this.processingTimeMS,
    required this.createdAt,
  });

  factory RequestApiLogModel.fromJson (Map<String, dynamic> json) {
    return RequestApiLogModel(
        requestApiLogID: (json["requestApiLogID"] as num).toInt(),
        userID: json["userID"] == null ? null : (json["userID"] as num).toInt(),
        username: json["username"] == null ? null : json["username"] as String,
        endpoint: json["endpoint"] as String,
        requestType: json["requestType"] as String,
        requestHeaders: json["requestHeaders"] as String,
        requestBody: json["requestBody"] == null ? null : json["requestBody"] as String,
        responseHeaders: json["responseHeaders"] as String,
        responseBody: json["responseBody"] == null ? null : json["responseBody"] as String,
        statusCode: (json["statusCode"] as num).toInt(),
        processingTimeMS: (json["processingTimeMS"] as num).toInt(),
        createdAt: DateTime.parse(json['createdAt'] as String)
    );
  }
}
