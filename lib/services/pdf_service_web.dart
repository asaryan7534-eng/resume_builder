// ignore_for_file: deprecated_member_use
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/resume_model.dart';
import '../templates/classic_template.dart';
import '../templates/modern_template.dart';

Future<String> createResumePdf(ResumeModel resume) async {
  final doc = pw.Document();

  final page = pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.all(24),
    build: (context) {
      return [
        if (resume.template == ResumeTemplate.modern)
          buildModernPdf(resume)
        else
          buildClassicPdf(resume),
      ];
    },
  );

  doc.addPage(page);
  final bytes = await doc.save();

  final blob = html.Blob([bytes], 'application/pdf');
  final url = html.Url.createObjectUrlFromBlob(blob);
  final anchor = html.AnchorElement(href: url)
    ..setAttribute('download', 'resume_${resume.id}.pdf')
    ..style.display = 'none';

  html.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
  html.Url.revokeObjectUrl(url);

  return 'Download started';
}
