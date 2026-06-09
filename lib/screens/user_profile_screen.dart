import 'package:flutter/material.dart';

class UserProfileScreen extends StatelessWidget {
  final dynamic user;

  const UserProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Fake Profile Image
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                'https://i.pravatar.cc/150?img=${user['id']}',
              ),
            ),

            const SizedBox(height: 20),

            Text(user['name'] ?? '', style: const TextStyle(fontSize: 22)),

            const SizedBox(height: 10),

            Text(user['email'] ?? ''),
          ],
        ),
      ),
    );
  }
}