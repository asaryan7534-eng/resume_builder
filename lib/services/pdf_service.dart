import '../models/resume_model.dart';

import 'pdf_service_io.dart' if (dart.library.html) 'pdf_service_web.dart' as pdf_impl;

class PdfService {
  Future<String> createResumePdf(ResumeModel resume) => pdf_impl.createResumePdf(resume);
}
