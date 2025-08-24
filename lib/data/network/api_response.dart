enum Status { loading, success, error }

class ApiResponse<T> {
  T? data;
  String? message;
  Status? status;
  bool success;
  int? statusCode;

  ApiResponse({
    this.data,
    this.message,
    this.status,
    this.success = false,
    this.statusCode,
  });

  ApiResponse.loading(this.message)
      : status = Status.loading,
        success = false,
        statusCode = null;

  ApiResponse.success(this.data, [this.message, this.statusCode])
      : status = Status.success,
        success = true;

  ApiResponse.error(this.message, [this.statusCode])
      : status = Status.error,
        success = false,
        data = null;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>)? fromJsonT,
  ) {
    try {
      // Extract basic fields
      final responseStatus = json['status'] as int?;
      final responseMessage = json['message'] as String?;
      final responseData = json['data'];

      // Determine success status
      bool isSuccess = false;
      if (responseStatus != null) {
        isSuccess = responseStatus >= 200 && responseStatus < 300;
      } else if (json['success'] != null) {
        isSuccess = json['success'] as bool;
      }

      // Parse data if fromJsonT is provided and data exists
      T? parsedData;
      if (fromJsonT != null && responseData != null) {
        if (responseData is Map<String, dynamic>) {
          parsedData = fromJsonT(responseData);
        } else if (responseData is List) {
          // Handle list responses - this is a special case for some endpoints
          // You might need to adjust this based on your specific API
          parsedData = fromJsonT({'list': responseData});
        }
      } else if (responseData != null) {
        // Fallback: try to cast directly if no parser provided
        parsedData = responseData as T;
      }

      return ApiResponse<T>(
        data: parsedData,
        message: responseMessage,
        status: isSuccess ? Status.success : Status.error,
        success: isSuccess,
        statusCode: responseStatus,
      );
    } catch (e) {
      return ApiResponse<T>.error(
        'Failed to parse response: $e',
        json['status'] as int?,
      );
    }
  }

  // Helper method to create ApiResponse from HTTP response
  static ApiResponse<T> fromHttpResponse<T>(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>)? fromJsonT, {
    int? statusCode,
  }) {
    final response = ApiResponse<T>.fromJson(json, fromJsonT);
    if (statusCode != null) {
      return response.copyWith(statusCode: statusCode);
    }
    return response;
  }

  // Copy with method for easy modifications
  ApiResponse<T> copyWith({
    T? data,
    String? message,
    Status? status,
    bool? success,
    int? statusCode,
  }) {
    return ApiResponse<T>(
      data: data ?? this.data,
      message: message ?? this.message,
      status: status ?? this.status,
      success: success ?? this.success,
      statusCode: statusCode ?? this.statusCode,
    );
  }

  bool get hasData => data != null;
  bool get isSuccess => status == Status.success;
  bool get isLoading => status == Status.loading;
  bool get isError => status == Status.error;

  @override
  String toString() {
    return "Status: $status \n Success: $success \n StatusCode: $statusCode \n Message: $message \n Data: $data";
  }
}