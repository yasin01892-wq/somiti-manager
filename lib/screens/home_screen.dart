import 'package:flutter/material.dart';
import '../members_screen.dart';
import '../payments_screen.dart';
import '../services/database.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int totalMembers = 0;
  int totalPayments = 0;
  int totalCollection = 0;
  int dueMembers = 0;

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    totalMembers =
        await DatabaseHelper.instance.getMemberCount();

    totalPayments =
        await DatabaseHelper.instance.getPaymentCount();

    totalCollection =
        await DatabaseHelper.instance.getTotalCollection();

    dueMembers =
        await DatabaseHelper.instance.getDueMemberCount();

    if (mounted) {
      setState(() {});
    }
  }

  Widget dashboardCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color,
              child: Icon(
                icon,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget menuButton(
    BuildContext context,
    String title,
    IconData icon,
    Widget screen,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
        ),
        icon: Icon(
          icon,
          color: Colors.white,
        ),
        label: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => screen,
            ),
          );

          loadDashboard();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SM Somiti Manager"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: loadDashboard,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            dashboardCard(
              "Total Members",
              totalMembers.toString(),
              Icons.people,
              Colors.blue,
            ),

            dashboardCard(
              "Total Collection",
              "৳$totalCollection",
              Icons.payments,
              Colors.green,
            ),

            dashboardCard(
              "Total Payments",
              totalPayments.toString(),
              Icons.receipt_long,
              Colors.orange,
            ),

            dashboardCard(
              "Due Members",
              dueMembers.toString(),
              Icons.warning,
              Colors.red,
            ),

            const SizedBox(height: 20),

            menuButton(
              context,
              "Members",
              Icons.people,
              const MembersScreen(),
            ),

            const SizedBox(height: 12),

            menuButton(
              context,
              "Monthly Collection",
              Icons.payments,
              const PaymentsScreen(),
            ),

            const SizedBox(height: 12),

            menuButton(
              context,
              "Payment History",
              Icons.history,
              const PaymentsScreen(),
            ),
          ],
        ),
      ),
    );
  }
}