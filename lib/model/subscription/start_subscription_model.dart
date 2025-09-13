class SubscriptionData {
  final int? userId;
  final String? amount;
  final int? transactionableId;
  final String? transactionableType;
  final String? updatedAt;
  final String? createdAt;
  final int? id;
  final String? courseSlug; // manually assigned, not from API

  SubscriptionData({
    this.userId,
    this.amount,
    this.transactionableId,
    this.transactionableType,
    this.updatedAt,
    this.createdAt,
    this.id,
    this.courseSlug,
  });

  factory SubscriptionData.fromJson(Map<String, dynamic> json) {
    return SubscriptionData(
      userId: json['user_id'],
      amount: json['amount'],
      transactionableId: json['transactionable_id'],
      transactionableType: json['transactionable_type'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      id: json['id'],
      // courseSlug NOT from API
    );
  }

  SubscriptionData copyWith({String? courseSlug}) {
    return SubscriptionData(
      userId: userId,
      amount: amount,
      transactionableId: transactionableId,
      transactionableType: transactionableType,
      updatedAt: updatedAt,
      createdAt: createdAt,
      id: id,
      courseSlug: courseSlug ?? this.courseSlug,
    );
  }
}

class SubscriptionResponse {
  final SubscriptionData data;

  SubscriptionResponse({required this.data});

  factory SubscriptionResponse.fromJson(Map<String, dynamic> json) {
    return SubscriptionResponse(
      data: SubscriptionData.fromJson(json['data']),
    );
  }
}
