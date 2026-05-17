import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/resume_model.dart';

Widget buildClassicFlutterPreview(ResumeModel resume) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.black12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(resume.address.isEmpty ? 'Address, City, Country' : resume.address,
            style: const TextStyle(color: Colors.black54, fontSize: 14)),
        const SizedBox(height: 20),
        _classicSection('Contact', [resume.email, resume.phone]),
        const SizedBox(height: 16),
        _classicSection('Education', resume.education),
        const SizedBox(height: 16),
        _classicSection('Experience', resume.experience),
        const SizedBox(height: 16),
        _classicSection('Skills', resume.skills),
      ],
    ),
  );
}

pw.Widget buildClassicPdf(ResumeModel resume) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
          style: pw.TextStyle(fontSize: 28, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 4),
      pw.Text(resume.address.isEmpty ? 'Address, City, Country' : resume.address,
          style: pw.TextStyle(fontSize: 12, color: PdfColors.grey800)),
      pw.Divider(height: 24, thickness: 1),
      _classicPdfSection('Contact', [resume.email, resume.phone]),
      pw.SizedBox(height: 16),
      _classicPdfSection('Education', resume.education),
      pw.SizedBox(height: 16),
      _classicPdfSection('Experience', resume.experience),
      pw.SizedBox(height: 16),
      _classicPdfSection('Skills', resume.skills),
    ],
  );
}

Widget _classicSection(String title, List<String> values) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      ...values.where((value) => value.trim().isNotEmpty).map(
            (value) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text('• $value', style: const TextStyle(fontSize: 14, height: 1.5)),
            ),
          ),
    ],
  );
}

pw.Widget _classicPdfSection(String title, List<String> values) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(title, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 8),
      ...values.where((value) => value.trim().isNotEmpty).map(
            (value) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 6),
              child: pw.Text('• $value', style: pw.TextStyle(fontSize: 11, lineSpacing: 1.4)),
            ),
          ),
    ],
  );
}
