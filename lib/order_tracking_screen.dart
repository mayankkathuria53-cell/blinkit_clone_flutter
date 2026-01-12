import 'package:flutter/material.dart';
import 'order_tracking_screen.dart';


class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  int currentStep = 1; // 0–3

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Tracking"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const SizedBox(height: 10),

            Stepper(
              currentStep: currentStep,
              controlsBuilder: (context, details) {
                return const SizedBox.shrink(); // hides default buttons
              },
              steps: const [
                Step(
                  title: Text("Order Placed"),
                  subtitle: Text("We have received your order"),
                  content: SizedBox.shrink(),
                  isActive: true,
                ),
                Step(
                  title: Text("Packed"),
                  subtitle: Text("Items are packed and ready to ship"),
                  content: SizedBox.shrink(),
                  isActive: true,
                ),
                Step(
                  title: Text("Out for Delivery"),
                  subtitle: Text("Delivery partner is on the way"),
                  content: SizedBox.shrink(),
                  isActive: true,
                ),
                Step(
                  title: Text("Delivered"),
                  subtitle: Text("Order delivered successfully"),
                  content: SizedBox.shrink(),
                  isActive: true,
                ),
              ],
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(14),
                  backgroundColor: Colors.green,
                ),
                onPressed: () {
                  setState(() {
                    if (currentStep < 3) {
                      currentStep++;
                    }
                  });
                },
                child: const Text(
                  "Update Status",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(14),
                  backgroundColor: Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    currentStep = 0;
                  });
                },
                child: const Text(
                  "Reset Status",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
