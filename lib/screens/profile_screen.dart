import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../widgets/profile_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isFollowing = false;

  final UserProfile user = const UserProfile(
    name: "John Doe",
    profession: "Flutter Developer",
    bio:
        "Passionate about creating user-friendly and engaging digital experiences.",
    email: "john.doe@example.com",
    phone: "+123 456 7890",
    imageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
    interests: [
      Interest(
        title: "Travel",
        description: "Exploring new places around the world",
        imageUrl: "https://picsum.photos/seed/travel/400/300",
      ),
      Interest(
        title: "Photography",
        description: "Capturing moments through the lens",
        imageUrl: "https://picsum.photos/seed/camera/400/300",
      ),
    ],
  );

  void _onFollowPressed() {
    setState(() {
      isFollowing = !isFollowing;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFollowing
              ? "You are now following ${user.name}"
              : "You unfollowed ${user.name}",
        ),
      ),
    );
  }

  void _onMessagePressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Message sent to ${user.name}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Personal Profile Card"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: ProfileCard(
              user: user,
              isFollowing: isFollowing,
              onFollowPressed: _onFollowPressed,
              onMessagePressed: _onMessagePressed,
            ),
          ),
        ),
      ),
    );
  }
}
