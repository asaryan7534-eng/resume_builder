import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/resume_model.dart';
import '../templates/classic_template.dart';
import '../templates/modern_template.dart';

class PdfService {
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
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/resume_${resume.id}.pdf');
    await file.writeAsBytes(bytes);
    return file.path;
  }
}
