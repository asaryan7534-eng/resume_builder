import 'package:flutter/material.dart';

import '../../models/resume_model.dart';

Widget buildExecutiveTemplatePreview(ResumeModel resume) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(26),
      boxShadow: [
        const BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.05),
          blurRadius: 20,
          offset: Offset(0, 14),
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
                        style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: 0.2)),
                    const SizedBox(height: 10),
                    Text(
                      resume.fullName.isEmpty
                          ? 'Business leader with strong strategic judgment and polished presentation.'
                          : 'Business leader with a demonstrated ability to deliver corporate strategy and measurable outcomes.',
                      style: const TextStyle(fontSize: 14, height: 1.8, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _metadataPill(resume.phone.isEmpty ? '+1 555 123 4567' : resume.phone),
                  const SizedBox(height: 10),
                  _metadataPill(resume.email.isEmpty ? 'name@example.com' : resume.email),
                  const SizedBox(height: 10),
                  _metadataPill(resume.address.isEmpty ? 'City, Country' : resume.address),
                ],
              ),
            ],
          ),
          const SizedBox(height: 26),
          const Divider(thickness: 1.1),
          const SizedBox(height: 26),
          _sectionTitle('Executive Summary'),
          Text(
            resume.fullName.isEmpty
                ? 'Strategic executive with deep experience in corporate operations, client relationships, and refined decision-making.'
                : 'Strategic executive with deep experience in corporate operations, client relationships, and refined decision-making.',
            style: const TextStyle(fontSize: 14, height: 1.8, color: Colors.black87),
          ),
          const SizedBox(height: 28),
          _sectionTitle('Experience'),
          ..._detailItems(resume.experience),
          const SizedBox(height: 24),
          _sectionTitle('Education'),
          ..._detailItems(resume.education),
          const SizedBox(height: 24),
          _sectionTitle('Skills'),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: resume.skills
                .where((value) => value.trim().isNotEmpty)
                .map((skill) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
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

Widget _metadataPill(String value) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(8),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    child: Text(value, style: const TextStyle(fontSize: 12, color: Colors.black87)),
  );
}

Widget _sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 0.2)),
  );
}

List<Widget> _detailItems(List<String> items) {
  return items
      .where((item) => item.trim().isNotEmpty)
      .map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(item, style: const TextStyle(fontSize: 14, height: 1.8, color: Colors.black87)),
          ))
      .toList();
}
