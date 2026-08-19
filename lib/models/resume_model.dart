class Resume {
  String id;
  String userId;
  String templateName;
  String fullName;
  String email;
  String phone;
  String address;
  String profileSummary;
  List<ResumeEducation> education;
  List<ResumeExperience> experience;
  List<String> skills;
  List<ResumeProject> projects;
  List<ResumeCertification> certifications;
  List<String> languages;
  String pdfUrl;
  DateTime createdAt;
  DateTime updatedAt;

  Resume({
    this.id = '',
    this.userId = '',
    this.templateName = 'Modern',
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.profileSummary = '',
    this.education = const [],
    this.experience = const [],
    this.skills = const [],
    this.projects = const [],
    this.certifications = const [],
    this.languages = const [],
    this.pdfUrl = '',
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}

class ResumeEducation {
  String institution;
  String degree;
  String fieldOfStudy;
  String startDate;
  String endDate;
  double gpa;
  String description;

  ResumeEducation({
    this.institution = '',
    this.degree = '',
    this.fieldOfStudy = '',
    this.startDate = '',
    this.endDate = '',
    this.gpa = 0.0,
    this.description = '',
  });
}

class ResumeExperience {
  String company;
  String position;
  String location;
  String startDate;
  String endDate;
  bool isCurrent;
  List<String> responsibilities;

  ResumeExperience({
    this.company = '',
    this.position = '',
    this.location = '',
    this.startDate = '',
    this.endDate = '',
    this.isCurrent = false,
    this.responsibilities = const [],
  });
}

class ResumeProject {
  String name;
  String description;
  List<String> technologies;
  String url;
  String startDate;
  String endDate;

  ResumeProject({
    this.name = '',
    this.description = '',
    this.technologies = const [],
    this.url = '',
    this.startDate = '',
    this.endDate = '',
  });
}

class ResumeCertification {
  String name;
  String issuer;
  String date;
  String url;

  ResumeCertification({
    this.name = '',
    this.issuer = '',
    this.date = '',
    this.url = '',
  });
}

class ResumeTemplate {
  String id;
  String name;
  String thumbnailUrl;
  bool isPremium;

  ResumeTemplate({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
    this.isPremium = false,
  });
}

class AIResumeRecommendation {
  String section;
  String currentContent;
  String suggestion;
  String reason;

  AIResumeRecommendation({
    required this.section,
    required this.currentContent,
    required this.suggestion,
    required this.reason,
  });
}
