class ApiResponse<T> {
  final int status;
  final T? data;
  final String message;

  ApiResponse({
    required this.status,
    this.data,
    required this.message,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json, 
    T Function(dynamic)? fromJsonT
  ) {
    return ApiResponse<T>(
      status: json['status'] ?? 0,
      data: fromJsonT != null && json['data'] != null 
          ? fromJsonT(json['data']) 
          : null,
      message: json['message'] ?? '',
    );
  }

  bool get isSuccess => status >= 200 && status < 300;
}