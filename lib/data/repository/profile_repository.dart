// lib/data/repository/profile_repository.dart

import '../services/database_service.dart';
import '../models/profile_model.dart';

class ProfileRepository {
  final DatabaseService _db = DatabaseService.instance;

  // ---- ABOUT ----
  Future<String> getAbout() async {
    final data = await _db.getAbout();
    return data?.content ?? '';
  }

  Future<void> saveAbout(String content) async {
    await _db.saveAbout(content);
  }

  // ---- WORK EXPERIENCE ----
  Future<String> getWorkExperience() async {
    final data = await _db.getWorkExperience();
    return data?.content ?? '';
  }

  Future<void> saveWorkExperience(String content) async {
    await _db.saveWorkExperience(content);
  }

  // ---- EDUCATION ----
  Future<String> getEducation() async {
    final data = await _db.getEducation();
    return data?.content ?? '';
  }

  Future<void> saveEducation(String content) async {
    await _db.saveEducation(content);
  }

  // ---- APPRECIATION ----
  Future<String> getAppreciation() async {
    final data = await _db.getAppreciation();
    return data?.content ?? '';
  }

  Future<void> saveAppreciation(String content) async {
    await _db.saveAppreciation(content);
  }

  // ---- SKILLS ----
  Future<List<String>> getSkills() async {
    final data = await _db.getSkills();
    return data.map((e) => e.name).toList();
  }

  Future<void> saveSkills(List<String> skills) async {
    final old = await _db.getSkills();
    for (final s in old) await _db.deleteSkill(s.id!);
    for (final name in skills) await _db.addSkill(name);
  }

  // ---- LANGUAGES ----
  Future<List<String>> getLanguages() async {
    final data = await _db.getLanguages();
    return data.map((e) => e.name).toList();
  }

  Future<void> saveLanguages(List<String> languages) async {
    final old = await _db.getLanguages();
    for (final l in old) await _db.deleteLanguage(l.id!);
    for (final name in languages) await _db.addLanguage(name);
  }

  // ---- RESUME ----
  Future<ResumeModel?> getResume() async {
    return _db.getResume();
  }

  Future<void> saveResume(ResumeModel resume) async {
    await _db.saveResume(resume);
  }

  Future<void> deleteResume() async {
    await _db.deleteResume();
  }
}
