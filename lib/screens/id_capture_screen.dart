import 'package:bank_app/screens/review_information_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class IDCaptureScreen extends StatefulWidget {
  final Map<String, dynamic> accountData;

  const IDCaptureScreen({super.key, required this.accountData});

  @override
  State<IDCaptureScreen> createState() => _IDCaptureScreenState();
}

class _IDCaptureScreenState extends State<IDCaptureScreen> {
  File? _frontIdImage;
  File? _backIdImage;
  File? _selfieWithIdImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _takePicture(int imageType) async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 800,
      maxHeight: 600,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() {
        switch (imageType) {
          case 1:
            _frontIdImage = File(image.path);
            break;
          case 2:
            _backIdImage = File(image.path);
            break;
          case 3:
            _selfieWithIdImage = File(image.path);
            break;
        }
      });
    }
  }

  Future<void> _pickFromGallery(int imageType) async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      maxHeight: 600,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() {
        switch (imageType) {
          case 1:
            _frontIdImage = File(image.path);
            break;
          case 2:
            _backIdImage = File(image.path);
            break;
          case 3:
            _selfieWithIdImage = File(image.path);
            break;
        }
      });
    }
  }

  void _submitForm() {
    if (_frontIdImage == null ||
        _backIdImage == null ||
        _selfieWithIdImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please capture all required images'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReviewInformationScreen(
          accountData: widget.accountData,
          idCardImage: _frontIdImage!, // Using front image as primary
        ),
      ),
    );
  }

  Widget _buildImageContainer(
    String title,
    String description,
    File? image,
    int imageType,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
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
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // Image Preview
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey.shade50,
            ),
            child: image == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_camera,
                        size: 40,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No image captured',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
          ),
          const SizedBox(height: 16),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _takePicture(imageType),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF2A900),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.camera_alt, size: 18),
                  label: const Text('Take Picture'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _pickFromGallery(imageType),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF008B3A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.photo_library, size: 18),
                  label: const Text('From Gallery'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ID Card Verification'),
        backgroundColor: const Color(0xFF008B3A),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),
            const Text(
              'National ID Card Verification',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF008B3A),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Please capture clear images of your National Identity Card',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 30),

            // Front ID Card Container
            _buildImageContainer(
              'Front of National ID',
              'Take a clear picture of the front side of your ID card',
              _frontIdImage,
              1,
            ),

            // Back ID Card Container
            _buildImageContainer(
              'Back of National ID',
              'Take a clear picture of the back side of your ID card',
              _backIdImage,
              2,
            ),

            // Selfie with ID Container
            _buildImageContainer(
              'Selfie with National ID',
              'Take a selfie while holding your ID card next to your face',
              _selfieWithIdImage,
              3,
            ),

            const SizedBox(height: 20),

            // Instructions
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Important Instructions:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '• Ensure all text on the ID card is clearly readable',
                    ),
                    SizedBox(height: 6),
                    Text(
                      '• Place the ID card on a flat surface with good lighting',
                    ),
                    SizedBox(height: 6),
                    Text('• Avoid shadows and glare on the ID card'),
                    SizedBox(height: 6),
                    Text(
                      '• For selfie, make sure your face and ID card are clearly visible',
                    ),
                    SizedBox(height: 6),
                    Text('• All images must be in focus and not blurry'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Submit Button
            ElevatedButton(
              onPressed: _submitForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF008B3A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Continue to Review'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
