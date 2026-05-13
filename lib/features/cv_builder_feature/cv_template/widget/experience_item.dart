import 'package:flutter/material.dart';

class ExperienceItem extends StatelessWidget {
  final String title;
  final String company;
  final String duration;
  final List<String> points;

  const ExperienceItem({
    super.key,
    required this.title,
    required this.company,
    required this.duration,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            company,
            style: const TextStyle(
              color: Colors.black,
              fontStyle: FontStyle.italic,
              fontSize: 8,
              fontWeight: FontWeight.normal,
            ),
          ),
          Text(
            duration,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 8,
              fontWeight: FontWeight.normal,
            ),
          ),
          const SizedBox(height: 4),
          ...points.map(
            (point) => Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('- ', style: TextStyle(fontSize: 7)),
                  Expanded(
                    child: Text(point, style: const TextStyle(fontSize: 7)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
