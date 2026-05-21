import 'package:flutter/material.dart';

import '../models/resume_model.dart';
import '../templates/template_factory.dart';

class ResumePreview extends StatelessWidget {
  final ResumeModel resume;

  const ResumePreview({super.key, required this.resume});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: getTemplatePreview(resume.template, resume),
      ),
    );
  }
}
