class Interest {
  final String title;
  final String description;
  final String imageUrl;

  const Interest({
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}

class UserProfile {
  final String name;
  final String profession;
  final String bio;
  final String email;
  final String phone;
  final String imageUrl;
  final List<Interest> interests;

  const UserProfile({
    required this.name,
    required this.profession,
    required this.bio,
    required this.email,
    required this.phone,
    required this.imageUrl,
    this.interests = const [],
  });
}
