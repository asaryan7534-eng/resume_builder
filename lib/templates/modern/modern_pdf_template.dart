import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../models/resume_model.dart';

pw.Widget buildModernTemplatePdf(ResumeModel resume) {
  final accent = PdfColor.fromHex('#0F766E');
  return pw.Container(
    decoration: pw.BoxDecoration(border: pw.Border.all(color: PdfColors.grey300, width: 0.8)),
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          flex: 3,
          child: pw.Container(
            color: accent,
            padding: const pw.EdgeInsets.all(20),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text('Contact', style: pw.TextStyle(color: PdfColors.white, fontSize: 12, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 10),
                _pdfSidebarItem(resume.email.isEmpty ? 'name@example.com' : resume.email),
                _pdfSidebarItem(resume.phone.isEmpty ? '+1 555 123 4567' : resume.phone),
                _pdfSidebarItem(resume.address.isEmpty ? 'City, Country' : resume.address),
                pw.SizedBox(height: 24),
                pw.Text('Skills', style: pw.TextStyle(color: PdfColors.white, fontSize: 12, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 10),
                pw.Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: resume.skills
                      .where((item) => item.trim().isNotEmpty)
                      .map((skill) => pw.Container(
                            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            decoration: pw.BoxDecoration(color: PdfColor(1.0, 1.0, 1.0), borderRadius: pw.BorderRadius.circular(6)),
                            child: pw.Text(skill, style: pw.TextStyle(color: PdfColors.white, fontSize: 10)),
                          ))
                      .toList(),
                ),
                pw.SizedBox(height: 24),
                pw.Text('Links', style: pw.TextStyle(color: PdfColors.white, fontSize: 12, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 10),
                _pdfSidebarItem(resume.fullName.isEmpty ? 'linkedin.com/in/profile' : 'linkedin.com/in/${resume.fullName.toLowerCase().replaceAll(' ', '')}'),
                _pdfSidebarItem('portfolio.example.com'),
              ],
            ),
          ),
        ),
        pw.Expanded(
          flex: 5,
          child: pw.Padding(
            padding: const pw.EdgeInsets.all(24),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
                    style: pw.TextStyle(fontSize: 28, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 10),
                pw.Text(
                  resume.fullName.isEmpty
                      ? 'Professional summary that highlights strategic thinking and leadership.'
                      : 'Professional leader with experience synthesizing business goals, operations, and team collaboration into strong results.',
                  style: pw.TextStyle(fontSize: 12, lineSpacing: 1.8, color: PdfColors.grey800),
                ),
                pw.SizedBox(height: 24),
                _pdfSectionTitle('Experience'),
                ..._pdfBulletList(resume.experience),
                pw.SizedBox(height: 18),
                _pdfSectionTitle('Education'),
                ..._pdfBulletList(resume.education),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

pw.Widget _pdfSidebarItem(String label) {
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 8),
    child: pw.Text(label, style: pw.TextStyle(color: PdfColors.white, fontSize: 10, lineSpacing: 1.6)),
  );
}

pw.Widget _pdfSectionTitle(String title) {
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 10),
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
