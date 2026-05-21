import 'package:flutter/material.dart';

import '../../models/resume_model.dart';

Widget buildModernTemplatePreview(ResumeModel resume) {
  final accentColor = const Color(0xFF0F766E);
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        const BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.06),
          blurRadius: 20,
          offset: Offset(0, 12),
        ),
      ],
    ),
    child: Row(
      children: [
        Expanded(
          flex: 3,
          child: Container(
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                bottomLeft: Radius.circular(24),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Contact', style: TextStyle(color: const Color.fromRGBO(255, 255, 255, 0.85), fontSize: 13, letterSpacing: 0.7)),
                const SizedBox(height: 10),
                _sidebarItem(resume.email.isEmpty ? 'name@example.com' : resume.email),
                _sidebarItem(resume.phone.isEmpty ? '+1 555 123 4567' : resume.phone),
                _sidebarItem(resume.address.isEmpty ? 'City, Country' : resume.address),
                const SizedBox(height: 28),
                Text('Skills', style: TextStyle(color: const Color.fromRGBO(255, 255, 255, 0.85), fontSize: 13, letterSpacing: 0.7)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: resume.skills
                      .where((value) => value.trim().isNotEmpty)
                      .map((skill) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(skill, style: const TextStyle(color: Colors.white, fontSize: 12)),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 28),
                Text('Links', style: TextStyle(color: const Color.fromRGBO(255, 255, 255, 0.85), fontSize: 13, letterSpacing: 0.7)),
                const SizedBox(height: 10),
                _sidebarItem(resume.fullName.isEmpty ? 'linkedin.com/in/profile' : 'linkedin.com/in/${resume.fullName.toLowerCase().replaceAll(' ', '')}'),
                _sidebarItem('portfolio.example.com'),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: 0.2)),
                const SizedBox(height: 10),
                Text(
                  resume.fullName.isEmpty
                      ? 'Professional summary that highlights strategic thinking and leadership.'
                      : 'Professional leader with experience synthesizing business goals, operations, and team collaboration into strong results.',
                  style: const TextStyle(fontSize: 14, height: 1.8, color: Colors.black87),
                ),
                const SizedBox(height: 24),
                _sectionTitle('Experience'),
                ..._experienceItems(resume.experience),
                const SizedBox(height: 22),
                _sectionTitle('Education'),
                ..._experienceItems(resume.education),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _sidebarItem(String label) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.6)),
  );
}

Widget _sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 0.3)),
  );
}

List<Widget> _experienceItems(List<String> items) {
  return items
      .where((item) => item.trim().isNotEmpty)
      .map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text('• $item', style: const TextStyle(fontSize: 14, height: 1.7, color: Colors.black87)),
          ))
      .toList();
}
