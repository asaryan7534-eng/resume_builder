import 'package:flutter/material.dart';

import '../../models/resume_model.dart';

Widget buildAtsTemplatePreview(ResumeModel resume) {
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
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: 0.2)),
          const SizedBox(height: 10),
          Text(
            resume.address.isEmpty ? 'Address • City • Country' : resume.address,
            style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.6),
          ),
          const SizedBox(height: 4),
          Text(
            '${resume.email.isEmpty ? 'name@example.com' : resume.email} • ${resume.phone.isEmpty ? '+1 555 123 4567' : resume.phone}',
            style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.6),
          ),
          const SizedBox(height: 28),
          const Divider(height: 2, thickness: 1.5),
          const SizedBox(height: 26),
          _sectionHeading('Summary'),
          Text(
            resume.fullName.isEmpty
                ? 'Professional summary designed to communicate value clearly and concisely for applicant tracking systems.'
                : 'Detail-oriented professional with a strong track record in delivering measurable outcomes and keeping priorities aligned with business goals.',
            style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.8),
          ),
          const SizedBox(height: 26),
          _sectionHeading('Experience'),
          ..._detailsList(resume.experience),
          const SizedBox(height: 24),
          _sectionHeading('Education'),
          ..._detailsList(resume.education),
          const SizedBox(height: 24),
          _sectionHeading('Skills'),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: resume.skills
                .where((item) => item.trim().isNotEmpty)
                .map((skill) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(skill, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                    ))
                .toList(),
          ),
        ],
      ),
    ),
  );
}

Widget _sectionHeading(String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.2)),
  );
}

List<Widget> _detailsList(List<String> values) {
  return values
      .where((value) => value.trim().isNotEmpty)
      .map((value) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              '• $value',
              style: const TextStyle(fontSize: 14, height: 1.7, color: Colors.black87),
            ),
          ))
      .toList();
}
