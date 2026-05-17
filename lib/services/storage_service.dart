import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/resume_model.dart';

class ResumeStorageService extends ChangeNotifier {
  static const _storageKey = 'saved_resumes';

  final List<ResumeModel> _resumes = [];
  SharedPreferences? _preferences;

  bool get isReady => _preferences != null;
  List<ResumeModel> get resumes => List.unmodifiable(_resumes);

  ResumeStorageService() {
    _initialize();
  }

  Future<void> _initialize() async {
    _preferences = await SharedPreferences.getInstance();
    await loadResumes();
  }

  Future<void> loadResumes() async {
    if (_preferences == null) {
      _preferences = await SharedPreferences.getInstance();
    }
    final stored = _preferences?.getStringList(_storageKey) ?? <String>[];
    _resumes
      ..clear()
      ..addAll(stored.map((item) => ResumeModel.fromJson(jsonDecode(item) as Map<String, dynamic>)));
    notifyListeners();
  }

  Future<void> saveResume(ResumeModel resume) async {
    if (_preferences == null) {
      _preferences = await SharedPreferences.getInstance();
    }

    final existingIndex = _resumes.indexWhere((item) => item.id == resume.id);
    if (existingIndex >= 0) {
      _resumes[existingIndex] = resume;
    } else {
      _resumes.insert(0, resume);
    }

    await _persist();
    notifyListeners();
  }

  Future<void> deleteResume(String id) async {
    _resumes.removeWhere((resume) => resume.id == id);
    await _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final payload = _resumes.map((resume) => jsonEncode(resume.toJson())).toList();
    await _preferences?.setStringList(_storageKey, payload);
  }
}
