import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../models/resume_model.dart';

pw.Widget buildAtsTemplatePdf(ResumeModel resume) {
  return pw.Container(
    padding: const pw.EdgeInsets.all(28),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
            style: pw.TextStyle(fontSize: 32, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 10),
        pw.Text(resume.address.isEmpty ? 'Address • City • Country' : resume.address,
            style: pw.TextStyle(fontSize: 11, color: PdfColors.grey800, height: 1.6)),
        pw.SizedBox(height: 4),
        pw.Text('${resume.email.isEmpty ? 'name@example.com' : resume.email} • ${resume.phone.isEmpty ? '+1 555 123 4567' : resume.phone}',
            style: pw.TextStyle(fontSize: 11, color: PdfColors.grey800, height: 1.6)),
        pw.SizedBox(height: 22),
        pw.Divider(thickness: 1.2, color: PdfColors.grey500),
        pw.SizedBox(height: 22),
        _pdfSectionTitle('Summary'),
        pw.Text(
          resume.fullName.isEmpty
              ? 'Professional summary designed to communicate value clearly and concisely for applicant tracking systems.'
              : 'Detail-oriented professional with a strong track record in delivering measurable outcomes and keeping priorities aligned with business goals.',
          style: pw.TextStyle(fontSize: 12, lineSpacing: 1.6),
        ),
        pw.SizedBox(height: 20),
        _pdfSectionTitle('Experience'),
        ..._pdfBulletList(resume.experience),
        pw.SizedBox(height: 18),
        _pdfSectionTitle('Education'),
        ..._pdfBulletList(resume.education),
        pw.SizedBox(height: 18),
        _pdfSectionTitle('Skills'),
        pw.Container(
          padding: const pw.EdgeInsets.symmetric(vertical: 4),
          child: pw.Wrap(
            spacing: 6,
            runSpacing: 6,
            children: resume.skills
                .where((item) => item.trim().isNotEmpty)
                .map((skill) => pw.Container(
                      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      decoration: pw.BoxDecoration(
                        color: PdfColors.grey300,
                        borderRadius: pw.BorderRadius.circular(5),
                      ),
                      child: pw.Text(skill, style: pw.TextStyle(fontSize: 10)),
                    ))
                .toList(),
          ),
        ),
      ],
    ),
  );
}

pw.Widget _pdfSectionTitle(String title) {
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 8),
    child: pw.Text(title, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
  );
}

List<pw.Widget> _pdfBulletList(List<String> values) {
  return values
      .where((value) => value.trim().isNotEmpty)
      .map((value) => pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 8),
            child: pw.Text('• $value', style: pw.TextStyle(fontSize: 11, lineSpacing: 1.6)),
          ))
      .toList();
}
