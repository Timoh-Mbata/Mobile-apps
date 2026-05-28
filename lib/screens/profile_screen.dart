import 'package:flutter/material.dart';
import 'dart:ui';


class ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const ProfileTile({
    super.key,
    required this.icon,
    required this.subtitle,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
        ),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.tealAccent.withOpacity(0.15),
          child: Icon(
            icon,
            color: Colors.tealAccent,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: Colors.grey.shade400,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      body: SingleChildScrollView(
        child: Stack(
          children: [

// Background image for burners
            Container(
              height: 320,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1503264116251-35a2694794413',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Dark overlay
            Container(
              height: 320,
              color: Colors.black.withOpacity(0.45),
            ),

            Column(
              children: [

                const SizedBox(height: 80),

                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 18,
                        sigmaY: 18,
                      ),
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.88,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.15),
                          ),
                        ),

                        child: Column(
                          children: [

                            // ================= PROFILE IMAGE =================

                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.tealAccent,
                                  width: 3,
                                ),
                              ),
                              child: const CircleAvatar(
                                radius: 55,
                                backgroundImage: NetworkImage(
                                  'https://images.unsplash.com/photo-1500648767791-00dcc994a43e',
                                ),
                              ),
                            ),

                            const SizedBox(height: 18),

                            // ================= NAME =================

                            const Text(
                              'Tim Mbata',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              'Data Scientist & Flutter Developer',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey.shade300,
                                fontSize: 15,
                              ),
                            ),

                            const SizedBox(height: 25),


                            Row(
                              children: [

                                // Edit Button
                                Expanded(
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.tealAccent,
                                      foregroundColor: Colors.black,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                    onPressed: () {},
                                    icon: const Icon(Icons.edit),
                                    label: const Text('Edit Profile'),
                                  ),
                                ),

                                const SizedBox(width: 14),

                                // Logout Button
                                Expanded(
                                  child: OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      side: const BorderSide(
                                        color: Colors.redAccent,
                                      ),
                                      foregroundColor: Colors.redAccent,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                    onPressed: () {},
                                    icon: const Icon(Icons.logout),
                                    label: const Text('Logout'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ================= DETAILS SECTION =================

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [

                      ProfileTile(
                        icon: Icons.email,
                        title: 'Email',
                        subtitle: 'timmbata@example.com',
                        onTap: () {},
                      ),

                      ProfileTile(
                        icon: Icons.phone,
                        title: 'Phone',
                        subtitle: '+254 712 345 678',
                        onTap: () {},
                      ),

                      ProfileTile(
                        icon: Icons.location_on,
                        title: 'Location',
                        subtitle: 'Nairobi, Kenya',
                        onTap: () {},
                      ),

                      ProfileTile(
                        icon: Icons.school,
                        title: 'University',
                        subtitle: 'Murang’a University',
                        onTap: () {},
                      ),

                      ProfileTile(
                        icon: Icons.code,
                        title: 'Skills',
                        subtitle: 'Flutter, Python, AI, Firebase',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}