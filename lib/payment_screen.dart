import 'package:flutter/material.dart';
import 'payment_screen.dart';

class PaymentScreen extends StatefulWidget {
  final double amount;

  const PaymentScreen({super.key, required this.amount});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = "UPI";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Payment"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Select payment method",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // PAYMENT METHODS
            paymentTile("UPI (Google Pay / PhonePe / Paytm)"),
            paymentTile("Debit / Credit Card"),
            paymentTile("Cash on Delivery"),

            const SizedBox(height: 20),

            const Text(
              "Payment Summary",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total Amount",
                    style: TextStyle(fontSize: 16)),
                Text("₹${widget.amount.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.all(15)),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Payment Successful"),
                        content: const Text(
                            "Your order has been placed successfully 🎉"),
                        actions: [
                          TextButton(
  onPressed: () {
    Navigator.pop(context); // close dialog
    Navigator.pop(context); // go back
  },
  child: const Text("OK"),
)


                            child: const Text("OK"),
                          )
                        ],
                      );
                    },
                  );
                },
                child: const Text("Pay Now",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget paymentTile(String method) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedMethod = method;
        });
      },
      child: Card(
        child: ListTile(
          leading: Radio(
            value: method,
            groupValue: selectedMethod,
            onChanged: (value) {
              setState(() {
                selectedMethod = value.toString();
              });
            },
          ),
          title: Text(method),
        ),
      ),
    );
  }
}
