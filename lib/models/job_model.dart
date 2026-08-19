class Job {
  String id;
  String title;
  String company;
  String companyLogoUrl;
  String location;
  String employmentType;
  String description;
  List<String> requirements;
  List<String> responsibilities;
  double salaryMin;
  double salaryMax;
  DateTime postedDate;
  DateTime deadline;
  List<String> skills;
  int applicants;
  bool remote;
  String industry;
  String experienceLevel;
  String educationLevel;

  Job({
    this.id = '',
    this.title = '',
    this.company = '',
    this.companyLogoUrl = '',
    this.location = '',
    this.employmentType = '',
    this.description = '',
    this.requirements = const [],
    this.responsibilities = const [],
    this.salaryMin = 0.0,
    this.salaryMax = 0.0,
    DateTime? postedDate,
    DateTime? deadline,
    this.skills = const [],
    this.applicants = 0,
    this.remote = false,
    this.industry = '',
    this.experienceLevel = '',
    this.educationLevel = '',
  })  : postedDate = postedDate ?? DateTime.now(),
        deadline = deadline ?? DateTime.now().add(const Duration(days: 30));
}

class JobApplication {
  String id;
  String jobId;
  String jobTitle;
  String companyName;
  String userId;
  String userName;
  DateTime appliedDate;
  String status; // "pending", "under review", "interview", "rejected", "accepted"
  String resumeUrl;
  String coverLetter;
  int matchPercentage;

  JobApplication({
    this.id = '',
    this.jobId = '',
    this.jobTitle = '',
    this.companyName = '',
    this.userId = '',
    this.userName = '',
    DateTime? appliedDate,
    this.status = 'pending',
    this.resumeUrl = '',
    this.coverLetter = '',
    this.matchPercentage = 0,
  }) : appliedDate = appliedDate ?? DateTime.now();
}

class MockTest {
  String id;
  String jobId;
  String title;
  String description;
  List<MockTestQuestion> questions;
  int timeLimit; // in minutes
  int passingScore;

  MockTest({
    this.id = '',
    this.jobId = '',
    this.title = '',
    this.description = '',
    this.questions = const [],
    this.timeLimit = 60,
    this.passingScore = 70,
  });
}

class MockTestQuestion {
  String id;
  String question;
  List<String> options;
  int correctOption;
  int marks;

  MockTestQuestion({
    this.id = '',
    this.question = '',
    this.options = const [],
    this.correctOption = 0,
    this.marks = 1,
  });
}

class MockTestResult {
  String id;
  String testId;
  String userId;
  String userName;
  int score;
  int totalMarks;
  DateTime completedAt;
  List<UserAnswer> answers;

  MockTestResult({
    this.id = '',
    this.testId = '',
    this.userId = '',
    this.userName = '',
    this.score = 0,
    this.totalMarks = 0,
    DateTime? completedAt,
    this.answers = const [],
  }) : completedAt = completedAt ?? DateTime.now();
}

class UserAnswer {
  String questionId;
  int selectedOption;
  bool isCorrect;

  UserAnswer({
    this.questionId = '',
    this.selectedOption = -1,
    this.isCorrect = false,
  });
}
