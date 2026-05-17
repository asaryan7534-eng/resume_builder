import 'package:flutter/material.dart';

import '../models/resume_model.dart';
import '../templates/classic_template.dart';
import '../templates/modern_template.dart';

class ResumePreview extends StatelessWidget {
  final ResumeModel resume;

  const ResumePreview({super.key, required this.resume});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: resume.template == ResumeTemplate.modern
            ? buildModernFlutterPreview(resume)
            : buildClassicFlutterPreview(resume),
      ),
    );
  }
}
