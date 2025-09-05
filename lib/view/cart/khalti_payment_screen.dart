import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:khalti_checkout_flutter/khalti_checkout_flutter.dart';
import 'dart:convert';

class KhaltiPaymentScreen extends StatefulWidget {
  const KhaltiPaymentScreen({super.key});

  @override
  State<KhaltiPaymentScreen> createState() => _KhaltiPaymentScreenState();
}

class _KhaltiPaymentScreenState extends State<KhaltiPaymentScreen> {
  String? _pidx;
  bool _isLoading = false;

  Future<void> _initiateKhaltiPayment() async {
    setState(() => _isLoading = true);

    final response = await http.post(
      Uri.parse('http://localhost:3000/initiate-payment'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "amount": 1500, // Rs. 15
        "order_id": "order_001",
        "product_name": "Basic Plan"
      }),
    );

    setState(() => _isLoading = false);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _pidx = data['pidx'];

      _startKhaltiCheckout(_pidx!);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to initiate payment")),
      );
    }
  }

  void _startKhaltiCheckout(String pidx) async {
    final khalti = await Khalti.init(
      enableDebugging: true,
      payConfig: KhaltiPayConfig(
        publicKey: 'test_public_key_xxx', // Use your public key
        pidx: pidx,
        environment: Environment.test,
      ),
      onPaymentResult: (result, khalti) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Payment Successful")),
        );
        print("Result: ${result.payload?.pidx}");
      },
      onMessage: (khalti,
          {description, statusCode, event, needsPaymentConfirmation}) {
        print('Khalti Event: $event');
      },
      onReturn: () {
        print("Returned from Khalti");
      },
    );

    khalti.open(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Khalti Payment")),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : ElevatedButton(
                onPressed: _initiateKhaltiPayment,
                child: const Text("Pay Rs. 15 via Khalti"),
              ),
      ),
    );
  }
}
