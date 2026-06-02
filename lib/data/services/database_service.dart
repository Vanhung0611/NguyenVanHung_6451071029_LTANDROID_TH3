// lib/data/services/database_service.dart

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/profile_model.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _db;
  DatabaseService._init();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'profile.db');
    return openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('CREATE TABLE about (id INTEGER PRIMARY KEY AUTOINCREMENT, content TEXT)');
    await db.execute('CREATE TABLE skills (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)');
    await db.execute('CREATE TABLE languages (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)');
    await db.execute('CREATE TABLE work_experience (id INTEGER PRIMARY KEY AUTOINCREMENT, content TEXT)');
    await db.execute('CREATE TABLE education (id INTEGER PRIMARY KEY AUTOINCREMENT, content TEXT)');
    await db.execute('CREATE TABLE appreciation (id INTEGER PRIMARY KEY AUTOINCREMENT, content TEXT)');
    await _createResumeTable(db);
  }

  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _createResumeTable(db);
    }
  }

  Future _createResumeTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS resumes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        file_name TEXT NOT NULL,
        file_path TEXT NOT NULL,
        file_size INTEGER NOT NULL,
        uploaded_at TEXT NOT NULL
      )
    ''');
  }

  // ---- ABOUT ----
  Future<AboutModel?> getAbout() async {
    final db = await database;
    final result = await db.query('about', limit: 1);
    if (result.isEmpty) return null;
    return AboutModel.fromMap(result.first);
  }

  Future saveAbout(String content) async {
    final db = await database;
    final existing = await getAbout();
    if (existing == null) {
      await db.insert('about', {'content': content});
    } else {
      await db.update('about', {'content': content}, where: 'id = ?', whereArgs: [existing.id]);
    }
  }

  // ---- SKILLS ----
  Future<List<SkillModel>> getSkills() async {
    final db = await database;
    final result = await db.query('skills');
    return result.map((e) => SkillModel.fromMap(e)).toList();
  }

  Future addSkill(String name) async {
    final db = await database;
    await db.insert('skills', {'name': name});
  }

  Future deleteSkill(int id) async {
    final db = await database;
    await db.delete('skills', where: 'id = ?', whereArgs: [id]);
  }

  // ---- LANGUAGES ----
  Future<List<LanguageModel>> getLanguages() async {
    final db = await database;
    final result = await db.query('languages');
    return result.map((e) => LanguageModel.fromMap(e)).toList();
  }

  Future addLanguage(String name) async {
    final db = await database;
    await db.insert('languages', {'name': name});
  }

  Future deleteLanguage(int id) async {
    final db = await database;
    await db.delete('languages', where: 'id = ?', whereArgs: [id]);
  }

  // ---- WORK EXPERIENCE ----
  Future<WorkExperienceModel?> getWorkExperience() async {
    final db = await database;
    final result = await db.query('work_experience', limit: 1);
    if (result.isEmpty) return null;
    return WorkExperienceModel.fromMap(result.first);
  }

  Future saveWorkExperience(String content) async {
    final db = await database;
    final existing = await getWorkExperience();
    if (existing == null) {
      await db.insert('work_experience', {'content': content});
    } else {
      await db.update('work_experience', {'content': content}, where: 'id = ?', whereArgs: [existing.id]);
    }
  }

  // ---- EDUCATION ----
  Future<EducationModel?> getEducation() async {
    final db = await database;
    final result = await db.query('education', limit: 1);
    if (result.isEmpty) return null;
    return EducationModel.fromMap(result.first);
  }

  Future saveEducation(String content) async {
    final db = await database;
    final existing = await getEducation();
    if (existing == null) {
      await db.insert('education', {'content': content});
    } else {
      await db.update('education', {'content': content}, where: 'id = ?', whereArgs: [existing.id]);
    }
  }

  // ---- APPRECIATION ----
  Future<AppreciationModel?> getAppreciation() async {
    final db = await database;
    final result = await db.query('appreciation', limit: 1);
    if (result.isEmpty) return null;
    return AppreciationModel.fromMap(result.first);
  }

  Future saveAppreciation(String content) async {
    final db = await database;
    final existing = await getAppreciation();
    if (existing == null) {
      await db.insert('appreciation', {'content': content});
    } else {
      await db.update('appreciation', {'content': content}, where: 'id = ?', whereArgs: [existing.id]);
    }
  }

  // ---- RESUME ----
  Future<ResumeModel?> getResume() async {
    final db = await database;
    final result = await db.query('resumes', orderBy: 'id DESC', limit: 1);
    if (result.isEmpty) return null;
    return ResumeModel.fromMap(result.first);
  }

  Future saveResume(ResumeModel resume) async {
    final db = await database;
    await db.delete('resumes');
    await db.insert('resumes', resume.toMap());
  }

  Future deleteResume() async {
    final db = await database;
    await db.delete('resumes');
  }
}
