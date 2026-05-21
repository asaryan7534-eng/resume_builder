import 'package:flutter/widgets.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/resume_model.dart';
import 'models/template_type.dart';
import 'ats/ats_template_screen.dart';
import 'ats/ats_pdf_template.dart';
import 'modern/modern_template_screen.dart';
import 'modern/modern_pdf_template.dart';
import 'executive/executive_template_screen.dart';
import 'executive/executive_pdf_template.dart';

Widget getTemplatePreview(TemplateType type, ResumeModel resume) {
  switch (type) {
    case TemplateType.ats:
      return buildAtsTemplatePreview(resume);
    case TemplateType.modern:
      return buildModernTemplatePreview(resume);
    case TemplateType.executive:
      return buildExecutiveTemplatePreview(resume);
  }
}

pw.Widget getPdfTemplate(TemplateType type, ResumeModel resume) {
  switch (type) {
    case TemplateType.ats:
      return buildAtsTemplatePdf(resume);
    case TemplateType.modern:
      return buildModernTemplatePdf(resume);
    case TemplateType.executive:
      return buildExecutiveTemplatePdf(resume);
  }
}
