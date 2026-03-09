import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/views/bottom_bar.dart';

class OrderSuccessScreen extends StatelessWidget {
  final String orderId;
  final String paymentMethod;
  final double? totalAmount;

  const OrderSuccessScreen({
    super.key,
    required this.orderId,
    required this.paymentMethod,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 80,
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    "Thank You for Your Order!",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Your order has been placed successfully.",
                    style: TextStyle(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 24),

                  _buildInfoRow("Order ID", "#$orderId"),
                  _buildInfoRow("Payment", paymentMethod),
                  _buildInfoRow("Total", "₹${totalAmount?.toStringAsFixed(2)}"),

                  const SizedBox(height: 16),

                  const Text(
                    "🚚 Estimated delivery in 3–5 business days",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),

                  const SizedBox(height: 24),

                  // SizedBox(
                  //   width: double.infinity,
                  //   child: ElevatedButton(
                  //     onPressed: () {
                  //       // Navigate to order tracking
                  //     },
                  //     child: const Text("Track Order"),
                  //   ),
                  // ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Provider.of<DataProvider>(context, listen: false).clearCart();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => BottomBar()),
                              (Route<dynamic> route) => false,
                        );
                      },
                      child: const Text("Continue Shopping"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
