import 'dart:io';

import 'package:bank_app/screens/review_information_screen.dart';
import 'package:flutter/material.dart';
import 'id_capture_screen.dart';

class AccountFormScreen extends StatefulWidget {
  final Map<String, dynamic>? existingData;
  final File? existingIdCardImage;

  const AccountFormScreen({
    super.key,
    this.existingData,
    this.existingIdCardImage,
  });

  @override
  State<AccountFormScreen> createState() => _AccountFormScreenState();
}

class _AccountFormScreenState extends State<AccountFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  String? _accountType;
  final List<String> _accountTypes = ['Savings', 'Current', 'Fixed Deposit'];

  String? _gender;
  final List<String> _genders = ['Male', 'Female'];

  @override
  void initState() {
    super.initState();
    // Pre-fill data if editing
    if (widget.existingData != null) {
      _firstNameController.text = widget.existingData!['firstName'] ?? '';
      _lastNameController.text = widget.existingData!['lastName'] ?? '';
      _emailController.text = widget.existingData!['email'] ?? '';
      _phoneController.text = widget.existingData!['phone'] ?? '';
      _addressController.text = widget.existingData!['address'] ?? '';
      _dobController.text = widget.existingData!['dob'] ?? '';
      _accountType = widget.existingData!['accountType'];
      _gender = widget.existingData!['gender'];
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void _continueToNextScreen() {
    if (_formKey.currentState!.validate()) {
      final updatedData = {
        'firstName': _firstNameController.text,
        'lastName': _lastNameController.text,
        'email': _emailController.text,
        'phone': _phoneController.text,
        'address': _addressController.text,
        'dob': _dobController.text,
        'accountType': _accountType,
        'gender': _gender,
      };

      // If we're editing (has existingData), go back to ReviewInformationScreen
      // If we're creating new, go to IDCaptureScreen
      if (widget.existingData != null) {
        // We're in edit mode - go back to review screen with updated data and existing ID card
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ReviewInformationScreen(
              accountData: updatedData,
              idCardImage:
                  widget.existingIdCardImage!, // Use the existing ID card image
            ),
          ),
        );
      } else {
        // We're in create mode - go to ID capture
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => IDCaptureScreen(accountData: updatedData),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Open New NBS Bank Account'),
        backgroundColor: Color(0xFF008B3A),

        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Personal Information',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Full Name Field
              TextFormField(
                controller: _firstNameController,
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  labelText: 'First Name',

                  prefixIcon: Icon(Icons.person),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFF008B3A),
                    ), // Border when not focused
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ), // Border when focused
                  ),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your first name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),
              TextFormField(
                controller: _lastNameController,
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  labelText: 'Last Name',

                  prefixIcon: Icon(Icons.person, color: Colors.black),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFF008B3A),
                    ), // Border when not focused
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ), // Border when focused
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your last name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Email Field
              TextFormField(
                controller: _emailController,
                cursorColor: Colors.black,
                decoration: const InputDecoration(
                  labelText: 'Email Address',

                  prefixIcon: Icon(Icons.email),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFF008B3A),
                    ), // Border when not focused
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ), // Border when focused
                  ),
                ),

                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  ).hasMatch(value)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Phone Field
              TextFormField(
                controller: _phoneController,
                cursorColor: Colors.black,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',

                  prefixIcon: Icon(Icons.phone),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFF008B3A),
                    ), // Border when not focused
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ), // Border when focused
                  ),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Date of Birth Field
              TextFormField(
                controller: _dobController,
                cursorColor: Colors.black,
                decoration: const InputDecoration(
                  labelText: 'Date of Birth',

                  prefixIcon: Icon(Icons.calendar_today),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFF008B3A),
                    ), // Border when not focused
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ), // Border when focused
                  ),
                ),
                readOnly: true,
                onTap: () => _selectDate(context),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select your date of birth';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _gender,
                decoration: const InputDecoration(
                  labelText: 'Gender',

                  prefixIcon: Icon(Icons.person),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFF008B3A),
                    ), // Border when not focused
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ), // Border when focused
                  ),
                ),
                items: _genders.map((String type) {
                  return DropdownMenuItem<String>(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _gender = newValue;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select gender';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),
              // Address Field
              TextFormField(
                controller: _addressController,
                cursorColor: Colors.black,
                decoration: const InputDecoration(
                  labelText: 'Address',

                  prefixIcon: Icon(Icons.home),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFF008B3A),
                    ), // Border when not focused
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ), // Border when focused
                  ),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Account Type Dropdown
              DropdownButtonFormField<String>(
                initialValue: _accountType,
                decoration: const InputDecoration(
                  labelText: 'Account Type',

                  prefixIcon: Icon(Icons.account_balance),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFF008B3A),
                    ), // Border when not focused
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2,
                    ), // Border when focused
                  ),
                ),
                items: _accountTypes.map((String type) {
                  return DropdownMenuItem<String>(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _accountType = newValue;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select account type';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              // Continue Button
              ElevatedButton(
                onPressed: _continueToNextScreen,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF008B3A),

                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _dobController.dispose();
    super.dispose();
  }
}
