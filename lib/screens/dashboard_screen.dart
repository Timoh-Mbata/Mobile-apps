import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'services_screen.dart';
import 'profile_screen.dart';
import 'contact_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // ANALYTICS DATA
    final List<Map<String, dynamic>> analytics = [
      {
        "title": "Projects",
        "value": "24",
        "icon": Icons.work,
      },
      {
        "title": "Clients",
        "value": "18",
        "icon": Icons.people,
      },
      {
        "title": "Revenue",
        "value": "\$12K",
        "icon": Icons.attach_money,
      },
      {
        "title": "AI Bots",
        "value": "9",
        "icon": Icons.smart_toy,
      },
    ];

    // SERVICES DATA
    final List<Map<String, dynamic>> services = [
      {
        "title": "Web Development",
        "icon": Icons.web,
      },
      {
        "title": "AI Automation",
        "icon": Icons.psychology,
      },
      {
        "title": "Data Analytics",
        "icon": Icons.analytics,
      },
      {
        "title": "Cyber Security",
        "icon": Icons.security,
      },
    ];

    return Scaffold(

      backgroundColor: AppColors.lightBackground,

      body: SafeArea(
        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // ================= HEADER =================

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Row(
                    children: [

                      // AVATAR
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.primaryGreen,

                        backgroundImage: const NetworkImage(
                          "https://images.unsplash.com/photo-1500648767791-00dcc994a43e",
                        ),
                      ),

                      const SizedBox(width: 15),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          const Text(
                            "Welcome Back 👋",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "Tim Mbata",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkBlue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // NOTIFICATION ICON
                  Container(
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: const Icon(
                      Icons.notifications_none,
                      size: 28,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // ================= DASHBOARD TITLE =================

              Text(
                "Business Dashboard",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBlue,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Manage your AI solutions and digital services.",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 30),

              // ================= ANALYTICS SECTION =================

              GridView.builder(

                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                itemCount: analytics.length,

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.2,
                ),

                itemBuilder: (context, index) {

                  final item = analytics[index];

                  return Container(

                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Container(
                          padding: const EdgeInsets.all(12),

                          decoration: BoxDecoration(
                            color: AppColors.primaryGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),

                          child: Icon(
                            item["icon"],
                            color: AppColors.primaryGreen,
                            size: 28,
                          ),
                        ),

                        const Spacer(),

                        Text(
                          item["value"],
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBlue,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          item["title"],
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 35),

              // ================= SERVICES =================

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Text(
                    "Our Services",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBlue,
                    ),
                  ),

                  TextButton(
                    onPressed: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ServicesScreen(),
                        ),
                      );

                    },

                    child: const Text(
                      "See All",
                      style: TextStyle(
                        color: AppColors.primaryGreen,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // HORIZONTAL SERVICES
              SizedBox(
                height: 180,

                child: ListView.builder(

                  scrollDirection: Axis.horizontal,

                  itemCount: services.length,

                  itemBuilder: (context, index) {

                    final service = services[index];

                    return GestureDetector(

                      onTap: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ServicesScreen(),
                          ),
                        );

                      },

                      child: Container(

                        width: 160,
                        margin: const EdgeInsets.only(right: 18),
                        padding: const EdgeInsets.all(20),

                        decoration: BoxDecoration(
                          color: AppColors.darkBlue,
                          borderRadius: BorderRadius.circular(26),
                        ),

                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            CircleAvatar(
                              radius: 28,
                              backgroundColor:
                              AppColors.primaryGreen,

                              child: Icon(
                                service["icon"],
                                color: Colors.white,
                                size: 30,
                              ),
                            ),

                            const Spacer(),

                            Text(
                              service["title"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Row(
                              children: [

                                Text(
                                  "Explore",
                                  style: TextStyle(
                                    color: AppColors.primaryGreen,
                                  ),
                                ),

                                SizedBox(width: 5),

                                Icon(
                                  Icons.arrow_forward,
                                  color: AppColors.primaryGreen,
                                  size: 18,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 35),

              // ================= QUICK ACCESS =================

              Text(
                "Quick Access",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBlue,
                ),
              ),

              const SizedBox(height: 20),

              // PROFILE BUTTON
              quickAccessCard(
                context,
                title: "Profile",
                subtitle: "Manage your account",
                icon: Icons.person,
                destination: const ProfileScreen(),
              ),

              const SizedBox(height: 16),

              // CONTACT BUTTON
              quickAccessCard(
                context,
                title: "Contact",
                subtitle: "Reach our support team",
                icon: Icons.contact_mail,
                destination: const ContactScreen(),
              ),

              const SizedBox(height: 16),

              // SERVICES BUTTON
              quickAccessCard(
                context,
                title: "Services",
                subtitle: "Explore digital capabilities",
                icon: Icons.design_services,
                destination: ServicesScreen(),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ================= QUICK ACCESS CARD =================

  Widget quickAccessCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Widget destination,
      }) {

    return GestureDetector(

      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => destination,
          ),
        );

      },

      child: Container(

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),

        child: Row(
          children: [

            CircleAvatar(
              radius: 28,
              backgroundColor:
              AppColors.primaryGreen.withOpacity(0.1),

              child: Icon(
                icon,
                color: AppColors.primaryGreen,
                size: 30,
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBlue,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    );
  }
}