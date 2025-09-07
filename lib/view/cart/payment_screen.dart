import 'package:flutter/material.dart';

import 'package:lms_mobile/view/cart/khalti_payment_screen.dart';

enum PaymentMethod { esewa, khalti, imepay }

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod? _selectedMethod = PaymentMethod.khalti; // default

  void _proceedToPayment() {
    if (_selectedMethod == null) return;

    switch (_selectedMethod) {
      case PaymentMethod.esewa:
        // Redirect to Esewa payment page/screen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const EsewaPaymentScreen()),
        );
        break;

      case PaymentMethod.khalti:
        // Redirect to Khalti payment page/screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (_) => const KhaltiSDKDemo(pidx: 'ZyzCEMLFz2QYFYfERGh8LE', amount:500,
                  // pidx: 'pidx_from_server_here',
                  // isTestMode: true,
                ),
          ),
        );
        break;

      case PaymentMethod.imepay:
        // Redirect to IME Pay payment page/screen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ImePayPaymentScreen()),
        );
        break;
      case null:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Payment Method")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildPaymentTile(
              PaymentMethod.esewa,
              "eSewa",
              "assets/payment/esewa.png",
            ),
            _buildPaymentTile(
              PaymentMethod.khalti,
              "Khalti",
              "assets/payment/khalti.png",
            ),
            _buildPaymentTile(
              PaymentMethod.imepay,
              "IME Pay",
              "assets/payment/imepay.png",
            ),
            const Spacer(),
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
          ],
        ),
      ),
    );
  }
}

class EsewaPaymentScreen extends StatelessWidget {
  const EsewaPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Redirecting to eSewa Payment...")),
    );
  }
}

// class KhaltiPaymentScreen extends StatelessWidget {
//   const KhaltiPaymentScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       body: Center(child: Text("Redirecting to Khalti Payment...")),
//     );
//   }
// }

class ImePayPaymentScreen extends StatelessWidget {
  const ImePayPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Redirecting to IME Pay Payment...")),
    );
  }
}
