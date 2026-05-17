import 'package:flutter/foundation.dart';

enum ResumeTemplate { modern, classic }

extension ResumeTemplateExtension on ResumeTemplate {
  String get title {
    switch (this) {
      case ResumeTemplate.modern:
        return 'Modern';
      case ResumeTemplate.classic:
        return 'Classic';
    }
  }

  String get description {
    switch (this) {
      case ResumeTemplate.modern:
        return 'Clean layout with accent header and cards.';
      case ResumeTemplate.classic:
        return 'Formal black & white resume with simple typography.';
    }
  }

  String get assetName {
    return title.toLowerCase();
  }
}

class ResumeModel {
  final String id;
  final String fullName;
  final String phone;
  final String email;
  final String address;
  final List<String> education;
  final List<String> experience;
  final List<String> skills;
  final ResumeTemplate template;
  final DateTime updatedAt;

  const ResumeModel({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.address,
    required this.education,
    required this.experience,
    required this.skills,
    required this.template,
    required this.updatedAt,
  });

  factory ResumeModel.empty([ResumeTemplate template = ResumeTemplate.modern]) {
    return ResumeModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fullName: '',
      phone: '',
      email: '',
      address: '',
      education: [''],
      experience: [''],
      skills: [''],
      template: template,
      updatedAt: DateTime.now(),
    );
  }

  factory ResumeModel.fromJson(Map<String, dynamic> json) {
    return ResumeModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      address: json['address'] as String,
      education: List<String>.from(json['education'] as List<dynamic>),
      experience: List<String>.from(json['experience'] as List<dynamic>),
      skills: List<String>.from(json['skills'] as List<dynamic>),
      template: ResumeTemplate.values.firstWhere(
        (item) => item.toString() == json['template'] as String,
        orElse: () => ResumeTemplate.modern,
      ),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'phone': phone,
      'email': email,
      'address': address,
      'education': education,
      'experience': experience,
      'skills': skills,
      'template': template.toString(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  ResumeModel copyWith({
    String? id,
    String? fullName,
    String? phone,
    String? email,
    String? address,
    List<String>? education,
    List<String>? experience,
    List<String>? skills,
    ResumeTemplate? template,
    DateTime? updatedAt,
  }) {
    return ResumeModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
      education: education ?? List<String>.from(this.education),
      experience: experience ?? List<String>.from(this.experience),
      skills: skills ?? List<String>.from(this.skills),
      template: template ?? this.template,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
