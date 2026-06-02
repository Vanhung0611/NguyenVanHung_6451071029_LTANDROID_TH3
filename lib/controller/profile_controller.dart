// lib/controller/profile_controller.dart

import 'package:flutter/material.dart';
import '../data/repository/profile_repository.dart';

class ProfileController extends ChangeNotifier {
  final ProfileRepository _repo = ProfileRepository();

  String about = '';
  String workExp = '';
  String education = '';
  String appreciation = '';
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
}