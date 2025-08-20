  enum Status { loading, success, error }


  class ApiResponse<T> {
    T? data;
    String? message;
    Status? status;
    bool success;

    ApiResponse({this.data, this.message, this.status, this.success = false});

    ApiResponse.loading(this.message) : status = Status.loading, success = false;
    ApiResponse.success(this.data, [this.message]) : status = Status.success, success = true;
    ApiResponse.error(this.message) : status = Status.error, success = false;

    factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(dynamic)? fromJsonT,
    ) {
      try {
        T? parsedData;
        if (fromJsonT != null && json['data'] != null) {
          parsedData = fromJsonT(json['data']);
        } else if (json['data'] != null) {
          parsedData = json['data'] as T;
        }

        final status = json['status'] ?? '';
        final message = json['message'] ?? '';
        
        bool isSuccess = false;
        if (json['success'] != null) {
          isSuccess = json['success'] as bool;
        } else if (status == 'success' || status == 'ok' || status == 'completed') {
          isSuccess = true;
        } else if (json['statusCode'] != null) {
          final statusCode = json['statusCode'] as int;
          isSuccess = statusCode >= 200 && statusCode < 300;
        }

        return ApiResponse<T>(
          data: parsedData,
          message: message,
          status: isSuccess ? Status.success : Status.error,
          success: isSuccess,
        );
      } catch (e) {
        return ApiResponse<T>(
          message: 'Failed to parse response: $e',
          status: Status.error,
          success: false,
        );
      }
    }

    @override
    String toString() {
      return "Status: $status \n Success: $success \n Message: $message \n Data: $data";
    }
  }