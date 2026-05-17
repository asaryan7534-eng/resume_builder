import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/resume_model.dart';

Widget buildModernFlutterPreview(ResumeModel resume) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        const BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.05),
          blurRadius: 16,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Color(0xFF006C68),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
                  style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('${resume.email.isEmpty ? 'email@example.com' : resume.email} • ${resume.phone.isEmpty ? '+123 456 7890' : resume.phone}',
                  style: const TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 8),
              Text(resume.address.isEmpty ? 'Address, City, Country' : resume.address,
                  style: const TextStyle(color: Colors.white70, fontSize: 14)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle('Education'),
              ..._previewItems(resume.education),
              const SizedBox(height: 16),
              _sectionTitle('Experience'),
              ..._previewItems(resume.experience),
              const SizedBox(height: 16),
              _sectionTitle('Skills'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: resume.skills
                    .where((item) => item.trim().isNotEmpty)
                    .map(
                      (skill) => Chip(
                        label: Text(skill),
                        backgroundColor: const Color(0xFFE0F2F1),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

pw.Widget buildModernPdf(ResumeModel resume) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Container(
        width: double.infinity,
        padding: const pw.EdgeInsets.all(18),
        decoration: pw.BoxDecoration(color: PdfColor(0.0, 0.42, 0.40)),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
                style: pw.TextStyle(color: PdfColors.white, fontSize: 28, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 6),
            pw.Text('${resume.email.isEmpty ? 'email@example.com' : resume.email} • ${resume.phone.isEmpty ? '+123 456 7890' : resume.phone}',
                style: pw.TextStyle(color: PdfColors.white, fontSize: 11)),
            pw.SizedBox(height: 4),
            pw.Text(resume.address.isEmpty ? 'Address, City, Country' : resume.address,
                style: pw.TextStyle(color: PdfColors.white, fontSize: 11)),
          ],
        ),
      ),
      pw.SizedBox(height: 18),
      _pdfSection('Education', resume.education),
      pw.SizedBox(height: 14),
      _pdfSection('Experience', resume.experience),
      pw.SizedBox(height: 14),
      pw.Text('Skills', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 8),
      pw.Wrap(
        spacing: 6,
        runSpacing: 6,
        children: resume.skills
            .where((item) => item.trim().isNotEmpty)
            .map((skill) => pw.Container(
                  padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: pw.BoxDecoration(
                    color: PdfColor(0.88, 0.95, 0.94),
                    borderRadius: pw.BorderRadius.circular(6),
                  ),
                  child: pw.Text(skill, style: pw.TextStyle(fontSize: 10)),
                ))
            .toList(),
      ),
    ],
  );
}

pw.Widget _pdfSection(String title, List<String> items) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(title, style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 8),
      ...items.where((item) => item.trim().isNotEmpty).map(
            (item) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 6),
              child: pw.Text('• $item', style: pw.TextStyle(fontSize: 11, lineSpacing: 1.4)),
            ),
          ),
    ],
  );
}

Widget _sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
  );
}

List<Widget> _previewItems(List<String> items) {
  return items
      .where((item) => item.trim().isNotEmpty)
      .map(
        (item) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text('• $item', style: const TextStyle(fontSize: 14, height: 1.5)),
        ),
      )
      .toList();
}
