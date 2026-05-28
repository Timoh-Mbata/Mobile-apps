import 'package:flutter/material.dart';

class ServicesScreen extends StatelessWidget {
  ServicesScreen({super.key});

  // Simulated backend/API data
  final List<Map<String, String>> services = [
    {
      "title": "Web Development",
      "description":
          "Modern responsive websites and web applications using Flutter, React, and modern backend technologies.",
      "icon": "web",
    },
    {
      "title": "AI Automation",
      "description":
          "Business workflow automation using Artificial Intelligence, chatbots, and smart data pipelines.",
      "icon": "ai",
    },
    {
      "title": "Data Analytics",
      "description":
          "Transform raw business data into actionable insights using dashboards and predictive analytics.",
      "icon": "analytics",
    },
    {
      "title": "Mobile App Development",
      "description":
          "Cross-platform Android and iOS applications built with Flutter for fast and scalable deployment.",
      "icon": "mobile",
    },
    {
      "title": "Cloud Integration",
      "description":
          "Deploy and manage scalable cloud infrastructure using Firebase, AWS, and modern DevOps tools.",
      "icon": "cloud",
    },
    {
      "title": "Cyber Security",
      "description":
          "Secure applications and systems with authentication, encryption, and penetration testing solutions.",
      "icon": "security",
    },
  ];

  // Dynamic icon selector
  IconData getServiceIcon(String iconName) {
    switch (iconName) {
      case "web":
        return Icons.web;
      case "ai":
        return Icons.smart_toy;
      case "analytics":
        return Icons.analytics;
      case "mobile":
        return Icons.phone_android;
      case "cloud":
        return Icons.cloud;
      case "security":
        return Icons.security;
      default:
        return Icons.miscellaneous_services;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Our Services",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            const Text(
              "Business Capabilities",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Explore our digital solutions designed to help businesses scale efficiently.",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 24),

            // Services List
            Expanded(
              child: ListView.builder(
                itemCount: services.length,

                itemBuilder: (context, index) {
                  final service = services[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 18),

                    child: Card(
                      elevation: 4,
                      shadowColor: Colors.black12,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(18.0),

                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Icon Container
                            Container(
                              height: 65,
                              width: 65,

                              decoration: BoxDecoration(
                                color: Colors.blue.shade100,
                                borderRadius: BorderRadius.circular(18),
                              ),

                              child: Icon(
                                getServiceIcon(service["icon"]!),
                                size: 32,
                                color: Colors.blue.shade700,
                              ),
                            ),

                            const SizedBox(width: 18),

                            // Text Section
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    service["title"]!,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    service["description"]!,
                                    style: TextStyle(
                                      fontSize: 15,
                                      height: 1.5,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),

                                  const SizedBox(height: 16),

                                  Row(
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {},

                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              Colors.blue.shade700,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 12,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),

                                        child: const Text(
                                          "Learn More",
                                          style: TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      const Icon(
                                        Icons.arrow_forward_ios,
                                        size: 16,
                                        color: Colors.grey,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}