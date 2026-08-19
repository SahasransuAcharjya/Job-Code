enum UserRole { student, university, employer }

class User {
  final String id;
  final String name;
  final String email;
  final String photoUrl;
  final UserRole role;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.photoUrl,
    required this.role,
  });
}

class StudentProfile {
  String id;
  String name;
  String email;
  String phone;
  String university;
  String degree;
  String major;
  List<String> skills;
  List<String> certifications;
  double gpa;
  DateTime graduationDate;
  String photoUrl;
  String about;
  List<Education> education;
  List<Experience> experience;
  List<Project> projects;
  int profileCompletionPercentage;

  StudentProfile({
    this.id = '',
    this.name = '',
    this.email = '',
    this.phone = '',
    this.university = '',
    this.degree = '',
    this.major = '',
    this.skills = const [],
    this.certifications = const [],
    this.gpa = 0.0,
    DateTime? graduationDate,
    this.photoUrl = '',
    this.about = '',
    this.education = const [],
    this.experience = const [],
    this.projects = const [],
    this.profileCompletionPercentage = 0,
  }) : graduationDate = graduationDate ?? DateTime.now();
}

class UniversityProfile {
  String id;
  String name;
  String location;
  int totalStudents;
  int placedStudents;
  double placementRate;
  List<String> topSkills;
  List<String> topCompanies;

  UniversityProfile({
    this.id = '',
    this.name = '',
    this.location = '',
    this.totalStudents = 0,
    this.placedStudents = 0,
    this.placementRate = 0.0,
    this.topSkills = const [],
    this.topCompanies = const [],
  });
}

class EmployerProfile {
  String id;
  String companyName;
  String industry;
  String description;
  String website;
  String location;
  String logoUrl;
  int jobsPosted;
  int applicationsReceived;

  EmployerProfile({
    this.id = '',
    this.companyName = '',
    this.industry = '',
    this.description = '',
    this.website = '',
    this.location = '',
    this.logoUrl = '',
    this.jobsPosted = 0,
    this.applicationsReceived = 0,
  });
}

class Education {
  String institution;
  String degree;
  DateTime startDate;
  DateTime endDate;
  double gpa;

  Education({
    this.institution = '',
    this.degree = '',
    DateTime? startDate,
    DateTime? endDate,
    this.gpa = 0.0,
  })  : startDate = startDate ?? DateTime.now(),
        endDate = endDate ?? DateTime.now();
}

class Experience {
  String company;
  String role;
  DateTime startDate;
  DateTime? endDate;
  String description;
  List<String> skills;

  Experience({
    this.company = '',
    this.role = '',
    DateTime? startDate,
    this.endDate,
    this.description = '',
    this.skills = const [],
  }) : startDate = startDate ?? DateTime.now();
}

class Project {
  String title;
  String description;
  DateTime startDate;
  DateTime? endDate;
  List<String> technologies;
  String url;

  Project({
    this.title = '',
    this.description = '',
    DateTime? startDate,
    this.endDate,
    this.technologies = const [],
    this.url = '',
  }) : startDate = startDate ?? DateTime.now();
}

class Post {
  String id;
  String userId;
  String userName;
  String userPhotoUrl;
  String content;
  DateTime createdAt;
  List<String> images;
  List<String> likes;
  List<Comment> comments;

  Post({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userPhotoUrl,
    required this.content,
    required this.createdAt,
    this.images = const [],
    this.likes = const [],
    this.comments = const [],
  });
}

class Comment {
  String id;
  String userId;
  String userName;
  String userPhotoUrl;
  String content;
  DateTime createdAt;

  Comment({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userPhotoUrl,
    required this.content,
    required this.createdAt,
  });
}
