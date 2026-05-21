enum TemplateType { ats, modern, executive }

extension TemplateTypeExtension on TemplateType {
  String get title {
    switch (this) {
      case TemplateType.ats:
        return 'ATS';
      case TemplateType.modern:
        return 'Modern';
      case TemplateType.executive:
        return 'Executive';
    }
  }

  String get description {
    switch (this) {
      case TemplateType.ats:
        return 'Clean single-column resume built for recruiter systems.';
      case TemplateType.modern:
        return 'Dynamic sidebar layout with polished professional styling.';
      case TemplateType.executive:
        return 'Luxury corporate resume with elegant spacing and hierarchy.';
    }
  }
}
