class NetworkResponse {
  final int statusCode;
  final dynamic body;
  final bool isSuccess;
  final String? errorMessage;

  NetworkResponse({
    required this.statusCode,
    required this.isSuccess,
    this.body,
    this.errorMessage,
  });
}
