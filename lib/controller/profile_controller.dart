// lib/controller/profile_controller.dart

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../data/models/profile_model.dart';
import '../data/repository/profile_repository.dart';

class ProfileController extends ChangeNotifier {
  final ProfileRepository _repo = ProfileRepository();

  String about = '';
  String workExp = '';
  String education = '';
  String appreciation = '';
  ResumeModel? resume;
  List<String> skills = [];
  List<String> languages = [];

  bool showAbout = false;
  bool showWork = false;
  bool showEducation = false;
  bool showAppreciation = false;
  bool showSkill = false;
  bool showLanguage = false;

  Future<void> loadAll() async {
    try {
      about        = await _repo.getAbout();
      workExp      = await _repo.getWorkExperience();
      education    = await _repo.getEducation();
      appreciation = await _repo.getAppreciation();
      resume       = await _repo.getResume();
      skills       = await _repo.getSkills();
      languages    = await _repo.getLanguages();

      if (about.isNotEmpty)        showAbout = true;
      if (workExp.isNotEmpty)      showWork = true;
      if (education.isNotEmpty)    showEducation = true;
      if (appreciation.isNotEmpty) showAppreciation = true;
      if (skills.isNotEmpty)       showSkill = true;
      if (languages.isNotEmpty)    showLanguage = true;
    } catch (e) {
      debugPrint('loadAll error: $e');
    }
    notifyListeners();
  }

  // ---- TOGGLE SHOW ----
  void toggleAbout()        { showAbout = true;        notifyListeners(); }
  void toggleWork()         { showWork = true;          notifyListeners(); }
  void toggleEducation()    { showEducation = true;     notifyListeners(); }
  void toggleAppreciation() { showAppreciation = true;  notifyListeners(); }
  void toggleSkill()        { showSkill = true;         notifyListeners(); }
  void toggleLanguage()     { showLanguage = true;      notifyListeners(); }

  // ---- TOGGLE HIDE ----
  void hideAbout()        { showAbout = false;        notifyListeners(); }
  void hideWork()         { showWork = false;          notifyListeners(); }
  void hideEducation()    { showEducation = false;     notifyListeners(); }
  void hideAppreciation() { showAppreciation = false;  notifyListeners(); }
  void hideSkill()        { showSkill = false;         notifyListeners(); }
  void hideLanguage()     { showLanguage = false;      notifyListeners(); }

  // ---- SAVE ----
  Future<void> saveAbout(String content) async {
    await _repo.saveAbout(content);
    await loadAll();
  }

  Future<void> saveWorkExperience(String content) async {
    await _repo.saveWorkExperience(content);
    await loadAll();
  }

  Future<void> saveEducation(String content) async {
    await _repo.saveEducation(content);
    await loadAll();
  }

  Future<void> saveAppreciation(String content) async {
    await _repo.saveAppreciation(content);
    await loadAll();
  }

  Future<void> saveSkills(List<String> newSkills) async {
    await _repo.saveSkills(newSkills);
    await loadAll();
  }

  Future<void> saveLanguages(List<String> newLanguages) async {
    await _repo.saveLanguages(newLanguages);
    await loadAll();
  }

  Future<void> uploadResume() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      withData: false,
    );
    if (result == null || result.files.single.path == null) return;

    final selectedFile = File(result.files.single.path!);
    final appDir = await getApplicationDocumentsDirectory();
    final resumeDir = Directory(p.join(appDir.path, 'resumes'));
    if (!await resumeDir.exists()) {
      await resumeDir.create(recursive: true);
    }

    final safeName = p.basename(result.files.single.name);
    final storedName = '${DateTime.now().millisecondsSinceEpoch}_$safeName';
    final storedPath = p.join(resumeDir.path, storedName);
    final storedFile = await selectedFile.copy(storedPath);

    if (resume != null) {
      final oldFile = File(resume!.filePath);
      if (await oldFile.exists()) {
        await oldFile.delete();
      }
    }

    await _repo.saveResume(
      ResumeModel(
        fileName: safeName,
        filePath: storedFile.path,
        fileSize: await storedFile.length(),
        uploadedAt: DateTime.now().toIso8601String(),
      ),
    );
    await loadAll();
  }

  Future<void> deleteResume() async {
    if (resume != null) {
      final file = File(resume!.filePath);
      if (await file.exists()) {
        await file.delete();
      }
    }

    await _repo.deleteResume();
    resume = null;
    notifyListeners();
  }
}
