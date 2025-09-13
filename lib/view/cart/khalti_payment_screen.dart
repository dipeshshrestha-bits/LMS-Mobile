import 'package:flutter/material.dart';
import 'package:khalti_checkout_flutter/khalti_checkout_flutter.dart';
import 'dart:developer';

class KhaltiSDKDemo extends StatefulWidget {
  final String pidx;
  final double amount;

  const KhaltiSDKDemo({
    super.key,
    required this.pidx,
    required this.amount, required String courseSlug,
  });

  @override
  State<KhaltiSDKDemo> createState() => _KhaltiSDKDemoState();
}

class _KhaltiSDKDemoState extends State<KhaltiSDKDemo> {
  late final Future<Khalti?> khalti;
  PaymentResult? paymentResult;

  @override
  void initState() {
    super.initState();

    final payConfig = KhaltiPayConfig(
      publicKey: 'live_public_key_979320ffda734d8e9f7758ac39ec775f',
      pidx: widget.pidx,
      // amount: (widget.amount * 100).toInt(), // Khalti needs amount in paisa
      environment: Environment.test,
    );

    khalti = Khalti.init(
      enableDebugging: true,
      payConfig: payConfig,
      onPaymentResult: (paymentResult, khalti) {
        log(paymentResult.toString());
        setState(() {
          this.paymentResult = paymentResult;
        });
        khalti.close(context);
      },
      onMessage: (
        khalti, {
        description,
        statusCode,
        event,
        needsPaymentConfirmation,
      }) async {
        log(
          'Description: $description, Status Code: $statusCode, Event: $event, NeedsPaymentConfirmation: $needsPaymentConfirmation',
        );
        khalti.close(context);
      },
      onReturn: () => log('Successfully redirected to return_url.'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Khalti Payment')),
      body: Center(
        child: FutureBuilder(
          future: khalti,
          initialData: null,
          builder: (context, snapshot) {
            final khaltiSnapshot = snapshot.data;
            if (khaltiSnapshot == null) {
              return const CircularProgressIndicator.adaptive();
            }
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/payment/khalti.png',
                  height: 200,
                  width: 200,
                ),
                const SizedBox(height: 50),
                Text(
                  'Rs. ${widget.amount.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 25),
                ),
                const SizedBox(height: 8),
                const Text('Total payment amount'),
                const SizedBox(height: 30),
                OutlinedButton(
                  onPressed: () => khaltiSnapshot.open(context),
                  child: const Text('Pay with Khalti'),
                ),
                const SizedBox(height: 40),
                paymentResult == null
                    ? Text(
                        'pidx: ${widget.pidx}',
                        style: const TextStyle(fontSize: 15),
                      )
                    : Column(
                        children: [
                          Text(
                            'pidx: ${paymentResult!.payload?.pidx ?? 'N/A'}',
                          ),
                          Text('Status: ${paymentResult!.payload?.status ?? 'N/A'}'),
                          Text(
                            'Amount Paid: ${paymentResult!.payload?.totalAmount ?? 'N/A'}',
                          ),
                          Text(
                            'Transaction ID: ${paymentResult!.payload?.transactionId ?? 'N/A'}',
                          ),
                        ],
                      ),
                const SizedBox(height: 30),
                
              ],
            );
          },
        ),
      ),
    );
  }
}
