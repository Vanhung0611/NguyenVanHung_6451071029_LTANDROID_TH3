class AboutModel {
  final int? id;
  final String content;

  AboutModel({this.id, required this.content});

  Map<String, dynamic> toMap() => {'id': id, 'content': content};

  factory AboutModel.fromMap(Map<String, dynamic> map) =>
      AboutModel(id: map['id'], content: map['content']);
}

class SkillModel {
  final int? id;
  final String name;

  SkillModel({this.id, required this.name});

  Map<String, dynamic> toMap() => {'id': id, 'name': name};

  factory SkillModel.fromMap(Map<String, dynamic> map) =>
      SkillModel(id: map['id'], name: map['name']);
}

class LanguageModel {
  final int? id;
  final String name;

  LanguageModel({this.id, required this.name});

  Map<String, dynamic> toMap() => {'id': id, 'name': name};

  factory LanguageModel.fromMap(Map<String, dynamic> map) =>
      LanguageModel(id: map['id'], name: map['name']);
}

class WorkExperienceModel {
  final int? id;
  final String content;

  WorkExperienceModel({this.id, required this.content});

  Map<String, dynamic> toMap() => {'id': id, 'content': content};

  factory WorkExperienceModel.fromMap(Map<String, dynamic> map) =>
      WorkExperienceModel(id: map['id'], content: map['content']);
}

class EducationModel {
  final int? id;
  final String content;

  EducationModel({this.id, required this.content});

  Map<String, dynamic> toMap() => {'id': id, 'content': content};

  factory EducationModel.fromMap(Map<String, dynamic> map) =>
      EducationModel(id: map['id'], content: map['content']);
}

class AppreciationModel {
  final int? id;
  final String content;

  AppreciationModel({this.id, required this.content});

  Map<String, dynamic> toMap() => {'id': id, 'content': content};

  factory AppreciationModel.fromMap(Map<String, dynamic> map) =>
      AppreciationModel(id: map['id'], content: map['content']);
}

class ResumeModel {
  final int? id;
  final String fileName;
  final String filePath;
  final int fileSize;
  final String uploadedAt;

  ResumeModel({
    this.id,
    required this.fileName,
    required this.filePath,
    required this.fileSize,
    required this.uploadedAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'file_name': fileName,
        'file_path': filePath,
        'file_size': fileSize,
        'uploaded_at': uploadedAt,
      };

  factory ResumeModel.fromMap(Map<String, dynamic> map) => ResumeModel(
        id: map['id'] as int?,
        fileName: map['file_name'] as String,
        filePath: map['file_path'] as String,
        fileSize: map['file_size'] as int,
        uploadedAt: map['uploaded_at'] as String,
      );
}
