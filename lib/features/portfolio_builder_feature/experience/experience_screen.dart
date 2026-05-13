
import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';

class ExperienceScreen extends StatelessWidget {
  final List<Map<String, dynamic>> experienceList;
  
  const ExperienceScreen({
    super.key,
    required this.experienceList,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // If no experience data, show empty state
    if (experienceList.isEmpty) {
      return const SizedBox.shrink(); 
    }

    return Container(
      padding: size.width < 380
          ? const EdgeInsets.only(top: 20, left: 20, right: 10)
          : const EdgeInsets.only(top: 20, left: 100, right: 10),
      width: size.width,
      color: Colors.grey[200],
      child: Column(
        children: [
          // Header section
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (size.width > 61)
                  CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 240, 240, 240),
                    radius: size.width < 384
                        ? size.width < 256
                            ? size.width < 209
                                ? 10
                                : 20
                            : 30
                        : 40,
                    child: const Icon(
                      
                      Icons.work_outline,
                      size: 40,
                      color: Color(0xff0066CC),
                    ),
                  ),
                const SizedBox(width: 10),
                if (size.width > 123)
               CustomTextAlart(
                    "Experience",
                    style: TextStyle(
                      fontSize: size.width < 412
                          ? size.width < 384
                              ? size.width < 256
                                  ? size.width < 209
                                      ? 10
                                      : 20
                                  : 30
                              : 35
                          : 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          
          // Experience items - using JSON data
          ...experienceList.map((experience) {
            return _ExperienceTile(
              company: experience['company'] ?? 'Company',
              role: experience['role'] ?? 'Role',
              duration: experience['duration'] ?? 'Duration',
              description: experience['description'] ?? '',
              companyLogo: experience['companyLogo'] ?? '',
              companyWebsite: experience['companyWebsite'] ?? '',
            );
          }),
        ],
      ),
    );
  }
}

class _ExperienceTile extends StatelessWidget {
  final String company;
  final String role;
  final String duration;
  final String description;
  final String companyLogo;
  final String companyWebsite;

  const _ExperienceTile({
    required this.company,
    required this.role,
    required this.duration,
    required this.description,
    required this.companyLogo,
    required this.companyWebsite,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool hideTimeline = size.width < 65;
    final bool isMobile = size.width < 600;

    if (isMobile) {
      return Container(
        margin: const EdgeInsets.only(bottom: 20, right: 10),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Company Logo and Name
              Row(
                children: [
                 Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      CustomTextAlart(
                          role,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
           CustomTextAlart(
                duration,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 12),
           CustomTextAlart(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      );
    }

    // Desktop/Tablet layout with timeline
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline
        if (!hideTimeline)
          Column(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: Color(0xff0066CC),
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 2,
                height: 120,
                margin: const EdgeInsets.symmetric(vertical: 4),
                color: Colors.black,
              ),
            ],
          ),
        if (!hideTimeline) const SizedBox(width: 20),

        // Experience content
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 30),
              child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Company Logo
                
                  // Experience details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                     CustomTextAlart(
                          role,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                     CustomTextAlart(
                          description,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
