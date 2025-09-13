import 'package:flutter/material.dart';
import 'package:lms_mobile/data/network/api_response.dart';
import 'package:lms_mobile/model/subscription/start_subscription_model.dart';
import 'package:lms_mobile/repository/subscription/strat_subscription_repository.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lms_mobile/view/cart/khalti_payment_screen.dart';

enum PaymentMethod { esewa, khalti, imepay }

class PaymentScreen extends StatefulWidget {
  final String courseSlug;

  const PaymentScreen({Key? key, required this.courseSlug}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod? _selectedMethod = PaymentMethod.khalti;
  bool isLoading = false;
  String? errorMessage;

  late final SubscriptionRepository repository;

  @override
  void initState() {
    super.initState();
    repository = SubscriptionRepository(); // Uses default NetworkApiService inside
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Payment Method")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildPaymentTile(PaymentMethod.esewa, "eSewa", "assets/payment/esewa.png"),
            _buildPaymentTile(PaymentMethod.khalti, "Khalti", "assets/payment/khalti.png"),
            _buildPaymentTile(PaymentMethod.imepay, "IME Pay", "assets/payment/imepay.png"),
            const Spacer(),
            if (isLoading)
              const CircularProgressIndicator()
            else
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: _proceedToPayment,
                  child: const Text(
                    "Proceed to Payment",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            if (errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(errorMessage!, style: const TextStyle(color: Colors.red)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentTile(PaymentMethod method, String title, String asset) {
    return ListTile(
      leading: Image.asset(asset, width: 32, height: 32),
      title: Text(title),
      trailing: Radio<PaymentMethod>(
        value: method,
        groupValue: _selectedMethod,
        onChanged: (value) {
          setState(() => _selectedMethod = value);
        },
      ),
      onTap: () => setState(() => _selectedMethod = method),
    );
  }

  Future<void> _proceedToPayment() async {
    if (_selectedMethod == null) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    switch (_selectedMethod!) {
      case PaymentMethod.esewa:
        setState(() => isLoading = false);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const EsewaPaymentScreen()),
        );
        break;

      case PaymentMethod.khalti:
        try {
          final ApiResponse<SubscriptionData> response =
              await repository.startSubscription(widget.courseSlug);

          setState(() => isLoading = false);

          if (response.status == Status.success && response.data != null) {
            final pidx = response.data!.transactionableId.toString(); // Example ID
            final paymentUrl = response.data!.transactionableType; // Assume it's a URL

            if (paymentUrl != null && await canLaunchUrl(Uri.parse(paymentUrl))) {
              await launchUrl(Uri.parse(paymentUrl), mode: LaunchMode.externalApplication);
            } else {
              setState(() {
                errorMessage = "Could not launch payment URL.";
              });
            }
          } else {
            setState(() {
              errorMessage = response.message ?? "Something went wrong.";
            });
          }
        } catch (e) {
          setState(() {
            isLoading = false;
            errorMessage = "Failed to start subscription: $e";
          });
        }
        break;

      case PaymentMethod.imepay:
        setState(() => isLoading = false);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ImePayPaymentScreen()),
        );
        break;
    }
  }
}

// Stub for eSewa screen
class EsewaPaymentScreen extends StatelessWidget {
  const EsewaPaymentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Redirecting to eSewa Payment...")),
    );
  }
}

// Stub for IME Pay screen
class ImePayPaymentScreen extends StatelessWidget {
  const ImePayPaymentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Redirecting to IME Pay Payment...")),
    );
  }
}
