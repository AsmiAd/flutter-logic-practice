import 'package:flutter/material.dart';
import '../widgets/profile_field.dart';
import '../widgets/profile_progress_card.dart';

class ProfileCompletionScreen extends StatefulWidget {
  const ProfileCompletionScreen({super.key});

  @override
  State<ProfileCompletionScreen> createState() =>
      _ProfileCompletionScreenState();
}

class _ProfileCompletionScreenState extends State<ProfileCompletionScreen> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();

  final TextEditingController addressController = TextEditingController();

  final TextEditingController bioController = TextEditingController();

  bool hasProfileImage = false;

  int get completedFields {
    int completed = 0;

    if (hasProfileImage) completed++;

    if (nameController.text.trim().isNotEmpty) completed++;

    if (emailController.text.trim().isNotEmpty) completed++;

    if (phoneController.text.trim().isNotEmpty) completed++;

    if (addressController.text.trim().isNotEmpty) completed++;

    if (bioController.text.trim().isNotEmpty) completed++;

    return completed;
  }

  double get completionPercentage {
    return (completedFields / 6) * 100;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    bioController.dispose();
    super.dispose();
  }

  void resetProfile() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    addressController.clear();
    bioController.clear();

    FocusScope.of(context).unfocus();

    setState(() {
      hasProfileImage = false;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Profile has been reset.")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Completion"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey.shade300,
                child: hasProfileImage
                    ? const Icon(Icons.person, size: 50, color: Colors.white)
                    : const Icon(Icons.camera_alt, size: 40),
              ),

              const SizedBox(height: 15),

              FilledButton.icon(
                onPressed: () {
                  setState(() {
                    hasProfileImage = !hasProfileImage;
                  });
                },
                icon: const Icon(Icons.upload),
                label: Text(hasProfileImage ? "Remove Image" : "Upload Image"),
              ),

              const SizedBox(height: 25),

              ProfileField(
                controller: nameController,
                label: "Name",
                icon: Icons.person,
                onChanged: () {
                  setState(() {});
                },
              ),

              ProfileField(
                controller: emailController,
                label: "Email",
                icon: Icons.email,
                onChanged: () {
                  setState(() {});
                },
              ),

              ProfileField(
                controller: phoneController,
                label: "Phone",
                icon: Icons.phone,
                onChanged: () {
                  setState(() {});
                },
              ),

              ProfileField(
                controller: addressController,
                label: "Address",
                icon: Icons.location_on,
                onChanged: () {
                  setState(() {});
                },
              ),

              ProfileField(
                controller: bioController,
                label: "Bio",
                icon: Icons.description,
                maxLines: 3,
                onChanged: () {
                  setState(() {});
                },
              ),

              const SizedBox(height: 25),

              ProfileProgressCard(
                completedFields: completedFields,
                totalFields: 6,
                percentage: completionPercentage,
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: resetProfile,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Reset"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
