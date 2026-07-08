import 'package:flutter/material.dart';
import 'package:somiti_manager/models/payment.dart';
import 'package:somiti_manager/services/database.dart';

class CollectPaymentScreen extends StatefulWidget {
  final Map<String, dynamic> member;

  const CollectPaymentScreen({
    super.key,
    required this.member,
  });

  @override
  State<CollectPaymentScreen> createState() =>
      _CollectPaymentScreenState();
}

class _CollectPaymentScreenState
    extends State<CollectPaymentScreen> {

  final monthController = TextEditingController();
  final yearController = TextEditingController();
  final amountController = TextEditingController();
  final fineController = TextEditingController();

  @override
  void initState() {
    super.initState();

    amountController.text =
        widget.member['monthlyFee'].toString();

    fineController.text = "0";

    final now = DateTime.now();

    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];

    monthController.text = months[now.month - 1];
    yearController.text = now.year.toString();
  }

  Future<void> savePayment() async {

    final memberId = widget.member['id'];

    final month = monthController.text.trim();

    final year =
        int.tryParse(yearController.text) ?? 0;

    final exists =
        await DatabaseHelper.instance.paymentExists(
      memberId,
      month,
      year,
    );

    if (exists) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "This member already paid this month.",
          ),
        ),
      );

      return;
    }

    final payment = Payment(
      memberId: memberId,
      month: month,
      year: year,
      amount:
          int.tryParse(amountController.text) ?? 0,
      fine:
          int.tryParse(fineController.text) ?? 0,
      paidDate:
          DateTime.now().toString().substring(0, 10),
      status: "Paid",
    );

    await DatabaseHelper.instance
        .insertPayment(payment.toMap());

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.green,
        content: Text(
          "Payment Saved Successfully",
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Collect Payment"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Card(
              elevation: 5,

              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Icon(
                    Icons.person,
                    color: Colors.white,
                  ),
                ),

                title: Text(
                  widget.member['name'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                subtitle: Text(
                  widget.member['phone'],
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: monthController,
              decoration: const InputDecoration(
                labelText: "Month",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: yearController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Year",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: fineController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Fine",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),

                onPressed: savePayment,

                icon: const Icon(
                  Icons.save,
                  color: Colors.white,
                ),

                label: const Text(
                  "Save Payment",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}