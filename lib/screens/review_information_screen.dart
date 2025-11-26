import 'package:flutter/material.dart';
import 'dart:io';
import 'success_screen.dart';
import 'account_form_screen.dart';
import 'id_capture_screen.dart';

class ReviewInformationScreen extends StatelessWidget {
  final Map<String, dynamic> accountData;
  final File idCardImage;

  const ReviewInformationScreen({
    super.key,
    required this.accountData,
    required this.idCardImage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Review Your Information"),
        backgroundColor: Color(0xFF008B3A),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Please confirm your details before submitting:",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 25),

            // Information Cards
            _buildInfoCard("Personal Information", [
              _infoTileWithEdit(
                "First Name",
                accountData['firstName'],
                () => _editPersonalInfo(context),
              ),
              _infoTileWithEdit(
                "Last Name",
                accountData['lastName'],
                () => _editPersonalInfo(context),
              ),
              _infoTileWithEdit(
                "Email",
                accountData['email'],
                () => _editPersonalInfo(context),
              ),
              _infoTileWithEdit(
                "Phone",
                accountData['phone'],
                () => _editPersonalInfo(context),
              ),
            ]),

            const SizedBox(height: 16),

            _buildInfoCard("Additional Details", [
              _infoTileWithEdit(
                "Address",
                accountData['address'],
                () => _editPersonalInfo(context),
              ),
              _infoTileWithEdit(
                "Date of Birth",
                accountData['dob'],
                () => _editPersonalInfo(context),
              ),
              _infoTileWithEdit(
                "Account Type",
                accountData['accountType'],
                () => _editPersonalInfo(context),
              ),
            ]),

            const SizedBox(height: 16),

            // ID Card Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "ID Card Image",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _editIDCard(context),
                        icon: Icon(
                          Icons.edit,
                          color: Color(0xFFF2A900),
                          size: 20,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      idCardImage,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SuccessScreen(
                        accountData: accountData,
                        idCardImage: idCardImage,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF008B3A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: const Text("Submit Application"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _infoTileWithEdit(String label, String value, VoidCallback onEdit) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onEdit,
            icon: Icon(Icons.edit, color: Color((0xFFF2A900)), size: 18),
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
          ),
        ],
      ),
    );
  }

  void _editPersonalInfo(BuildContext context) {
    // Navigate back to AccountFormScreen with current data
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => AccountFormScreen(
          //key: Key('edit_form'),
          existingData: accountData,
          existingIdCardImage: idCardImage,
        ),
      ),
    );
  }

  void _editIDCard(BuildContext context) {
    // Navigate back to IDCaptureScreen with current data
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => IDCaptureScreen(accountData: accountData),
      ),
    );
  }
}
