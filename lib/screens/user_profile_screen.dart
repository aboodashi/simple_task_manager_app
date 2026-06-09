import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:task_manager_app/models/user_model.dart';
import 'package:task_manager_app/screens/home_screen.dart';
import 'package:task_manager_app/services/auth_service.dart';

class UserProfileScreen extends StatelessWidget {
  final dynamic user;
  final AuthService _authService = AuthService();

  const UserProfileScreen({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    final bool isCurrentUser = user == null;

    if (isCurrentUser) {
      return Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: const Text('My Profile'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        body: FutureBuilder<UserModel?>(
          future: _authService.fetchCurrentUser(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final userModel = snapshot.data;
            final String name =
                userModel?.name ?? currentUser?.displayName ?? 'Firebase User';
            final String email =
                userModel?.email ?? currentUser?.email ?? 'No Email';
            final DateTime? createdAt = userModel?.createdAt;
            final String avatarUrl =
                'https://ui-avatars.com/api/?name=${Uri.encodeComponent(name)}&background=6366F1&color=fff&size=150';

            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _buildProfileBody(
                key: ValueKey(name + email),
                context: context,
                name: name,
                email: email,
                avatarUrl: avatarUrl,
                isCurrentUser: true,
                uid: currentUser?.uid,
                createdAt: createdAt,
              ),
            );
          },
        ),
      );
    } else {
      final String name = user['name'] ?? '';
      final String email = user['email'] ?? '';
      final String avatarUrl = user['id'] != null
          ? 'https://i.pravatar.cc/150?img=${user['id']}'
          : 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(name)}&background=6366F1&color=fff&size=150';

      return Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: const Text('Profile Detail'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        body: _buildProfileBody(
          context: context,
          name: name,
          email: email,
          avatarUrl: avatarUrl,
          isCurrentUser: false,
        ),
      );
    }
  }

  Widget _buildProfileBody({
    required BuildContext context,
    required String name,
    required String email,
    required String avatarUrl,
    required bool isCurrentUser,
    String? uid,
    DateTime? createdAt,
  }) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Top Header styling
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            padding: const EdgeInsets.only(bottom: 40, top: 20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 56,
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  email,
                  style: const TextStyle(fontSize: 16, color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildProfileRow(
                      icon: Icons.person_outline,
                      label: 'Name',
                      value: name,
                    ),
                    const Divider(height: 30),
                    _buildProfileRow(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      value: email,
                    ),
                    if (createdAt != null) ...[
                      const Divider(height: 30),
                      _buildProfileRow(
                        icon: Icons.calendar_today_outlined,
                        label: 'Member Since',
                        value:
                            '${createdAt.year}-${createdAt.month.toString().padLeft(2, '0')}-${createdAt.day.toString().padLeft(2, '0')}',
                      ),
                    ],
                    if (isCurrentUser && uid != null) ...[
                      const Divider(height: 30),
                      _buildProfileRow(
                        icon: Icons.fingerprint,
                        label: 'User ID',
                        value: uid,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 40),

          if (isCurrentUser)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.playlist_add_check),
                      label: const Text(
                        "Go to Task Manager",
                        style: TextStyle(fontSize: 16),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/home');
                      },
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.logout),
                      label: const Text(
                        "Log Out",
                        style: TextStyle(fontSize: 16),
                      ),
                      onPressed: () async {
                        await _authService.signOut();
                        if (context.mounted) {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/login',
                            (route) => false,
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildProfileRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.indigo, size: 28),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
