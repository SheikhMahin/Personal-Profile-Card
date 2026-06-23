import 'package:flutter/material.dart';
import '../models/user_profile.dart';

class ProfileDetailsDialog extends StatelessWidget {
  final UserProfile user;

  const ProfileDetailsDialog({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Profile Details"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Name: ${user.name}"),
          const SizedBox(height: 8),
          Text("Profession: ${user.profession}"),
          const SizedBox(height: 8),
          Text("Bio: ${user.bio}"),
          const SizedBox(height: 8),
          Text("Email: ${user.email}"),
          const SizedBox(height: 8),
          Text("Phone: ${user.phone}"),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Close"),
        ),
      ],
    );
  }
}
