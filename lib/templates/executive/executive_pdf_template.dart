import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../models/resume_model.dart';

pw.Widget buildExecutiveTemplatePdf(ResumeModel resume) {
  return pw.Container(
    padding: const pw.EdgeInsets.all(28),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
                      style: pw.TextStyle(fontSize: 32, fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    'Strategic executive with deep experience in corporate operations, client relationships, and refined decision-making.',
                    style: pw.TextStyle(fontSize: 12, lineSpacing: 1.8, color: PdfColors.grey800),
                  ),
                ],
              ),
            ),
            pw.SizedBox(width: 20),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                _pdfPill(resume.phone.isEmpty ? '+1 555 123 4567' : resume.phone),
                pw.SizedBox(height: 8),
                _pdfPill(resume.email.isEmpty ? 'name@example.com' : resume.email),
                pw.SizedBox(height: 8),
                _pdfPill(resume.address.isEmpty ? 'City, Country' : resume.address),
              ],
            ),
          ],
        ),
        pw.SizedBox(height: 26),
        pw.Divider(color: PdfColors.grey500, thickness: 1.1),
        pw.SizedBox(height: 26),
        _pdfSectionTitle('Executive Summary'),
        pw.Text(
          'Strategic executive with deep experience in corporate operations, client relationships, and refined decision-making.',
          style: pw.TextStyle(fontSize: 12, lineSpacing: 1.8, color: PdfColors.grey800),
        ),
        pw.SizedBox(height: 22),
        _pdfSectionTitle('Experience'),
        ..._pdfList(resume.experience),
        pw.SizedBox(height: 18),
        _pdfSectionTitle('Education'),
        ..._pdfList(resume.education),
        pw.SizedBox(height: 18),
        _pdfSectionTitle('Skills'),
        pw.Wrap(
          spacing: 6,
          runSpacing: 6,
          children: resume.skills
              .where((item) => item.trim().isNotEmpty)
              .map((skill) => pw.Container(
                    padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.grey400),
                      borderRadius: pw.BorderRadius.circular(6),
                    ),
                    child: pw.Text(skill, style: pw.TextStyle(fontSize: 10, color: PdfColors.grey900)),
                  ))
              .toList(),
        ),
      ],
    ),
  );
}

pw.Widget _pdfPill(String value) {
  return pw.Container(
    decoration: pw.BoxDecoration(color: PdfColors.grey200, borderRadius: pw.BorderRadius.circular(8)),
    padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: pw.Text(value, style: pw.TextStyle(fontSize: 10, color: PdfColors.grey900)),
  );
}

pw.Widget _pdfSectionTitle(String title) {
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 8),
    child: pw.Text(title, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
  );
}

List<pw.Widget> _pdfList(List<String> values) {
  return values
      .where((value) => value.trim().isNotEmpty)
      .map((value) => pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 8),
            child: pw.Text('• $value', style: pw.TextStyle(fontSize: 11, lineSpacing: 1.7, color: PdfColors.grey800)),
          ))
      .toList();
}
