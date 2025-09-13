import 'package:flutter/material.dart';
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/model/subscription/start_subscription_model.dart';
import 'package:lms_mobile/repository/subscription/strat_subscription_repository.dart';

class SubscriptionViewModel extends ChangeNotifier {
  final SubscriptionRepository repository;

  /// Holds the API response for a subscription attempt
  ApiResponse<SubscriptionData>? subscriptionResponse;

  /// UI state
  bool isLoading = false;
  String? errorMessage;

  SubscriptionViewModel({required this.repository});

  /// Starts a course subscription and updates the UI state accordingly
  Future<void> startSubscription({required String courseSlug}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final response = await repository.startSubscription(courseSlug);

    isLoading = false;

    if (response.status == Status.success) {
      subscriptionResponse = response;
      errorMessage = null;
    } else {
      errorMessage = response.message ?? "Something went wrong.";
      subscriptionResponse = null;
    }

    notifyListeners();
  }
}
