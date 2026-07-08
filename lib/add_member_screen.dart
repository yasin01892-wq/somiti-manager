import 'package:flutter/material.dart';
import 'package:somiti_manager/models/member.dart';
import 'package:somiti_manager/services/database.dart';

class AddMemberScreen extends StatefulWidget {
  final Member? member;

  const AddMemberScreen({
    super.key,
    this.member,
  });

  @override
  State<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<AddMemberScreen> {
  final nameController = TextEditingController();
  final fatherController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final joinDateController = TextEditingController();
  final monthlyFeeController = TextEditingController();

  bool isEdit = false;

  @override
  void initState() {
    super.initState();

    if (widget.member != null) {
      isEdit = true;

      nameController.text = widget.member!.name;
      fatherController.text = widget.member!.fatherName;
      phoneController.text = widget.member!.phone;
      addressController.text = widget.member!.address;
      joinDateController.text = widget.member!.joinDate;
      monthlyFeeController.text =
          widget.member!.monthlyFee.toString();
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    fatherController.dispose();
    phoneController.dispose();
    addressController.dispose();
    joinDateController.dispose();
    monthlyFeeController.dispose();

    super.dispose();
  }

  Future<void> saveMember() async {
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Member Name is required"),
        ),
      );
      return;
    }

    final member = Member(
      id: widget.member?.id,
      name: nameController.text.trim(),
      fatherName: fatherController.text.trim(),
      phone: phoneController.text.trim(),
      address: addressController.text.trim(),
      joinDate: joinDateController.text.trim(),
      monthlyFee:
          int.tryParse(monthlyFeeController.text) ?? 0,
    );

    if (isEdit) {
      await DatabaseHelper.instance.updateMember(
        member.toMap(),
      );
    } else {
      await DatabaseHelper.instance.insertMember(
        member.toMap(),
      );
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEdit
              ? "Member Updated Successfully"
              : "Member Saved Successfully",
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit
              ? "Edit Member"
              : "Add Member",
        ),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
                        TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Member Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: fatherController,
              decoration: const InputDecoration(
                labelText: "Father Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Phone Number",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: addressController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Address",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: joinDateController,
              decoration: const InputDecoration(
                labelText: "Join Date",
                hintText: "01-07-2026",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: monthlyFeeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Monthly Fee",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: saveMember,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  isEdit
                      ? "Update Member"
                      : "Save Member",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}