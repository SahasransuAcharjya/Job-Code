import '../models/resume_model.dart';
import '../models/job_model.dart';

class AIService {
  // Simulate AI-powered resume suggestions
  static List<AIResumeRecommendation> getResumeRecommendations(Resume resume) {
    // Placeholder for AI recommendations
    // In a real app, this would use ML models
    
    List<AIResumeRecommendation> recommendations = [];
    
    // Check profile summary
    if (resume.profileSummary.isEmpty || resume.profileSummary.length < 50) {
      recommendations.add(
        AIResumeRecommendation(
          section: 'Profile Summary',
          currentContent: resume.profileSummary,
          suggestion: 'Consider adding a detailed professional summary highlighting your key achievements and skills. Aim for 3-5 sentences that showcase your value proposition.',
          reason: 'A strong summary helps recruiters quickly understand your background and unique value.',
        ),
      );
    }
    
    // Check skills section
    if (resume.skills.length < 5) {
      recommendations.add(
        AIResumeRecommendation(
          section: 'Skills',
          currentContent: resume.skills.join(', '),
          suggestion: 'Expand your skills section to include both technical and soft skills. Consider categorizing them (e.g., Programming Languages, Tools, Soft Skills).',
          reason: 'A comprehensive skills section helps you pass ATS (Applicant Tracking Systems) and shows your versatility.',
        ),
      );
    }
    
    // Check experience descriptions
    for (int i = 0; i < resume.experience.length; i++) {
      var exp = resume.experience[i];
      if (exp.responsibilities.isEmpty || exp.responsibilities.length < 2) {
        recommendations.add(
          AIResumeRecommendation(
            section: 'Experience: ${exp.position} at ${exp.company}',
            currentContent: exp.responsibilities.join('\n'),
            suggestion: 'Use action verbs and quantify your achievements. For example: "Increased user engagement by 25% through implementation of new features" instead of "Improved user engagement".',
            reason: 'Specific, measurable achievements demonstrate your impact and are more persuasive to hiring managers.',
          ),
        );
      }
    }
    
    return recommendations;
  }
  
  // Simulate AI job matching
  static List<String> getMatchedJobIds(String userId, List<Job> allJobs) {
    // This would use ML models in a real app
    // Here, we're using a simple keyword matching algorithm
    
    // Pretend we have the user's skills
    List<String> userSkills = ['Flutter', 'Dart', 'Firebase', 'Mobile Development', 'UI/UX'];
    
    // Score each job based on skill match
    Map<String, int> jobScores = {};
    
    for (var job in allJobs) {
      int score = 0;
      
      for (var skill in job.skills) {
        if (userSkills.contains(skill)) {
          score += 10;
        }
      }
      
      // Add some randomization for demonstration
      score += (DateTime.now().millisecondsSinceEpoch % 20).toInt();
      
      jobScores[job.id] = score;
    }
    
    // Sort by score
    List<MapEntry<String, int>> sortedEntries = jobScores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    
    // Return top 3 job IDs
    return sortedEntries.take(3).map((e) => e.key).toList();
  }
  
  // Get match percentage between user and job
  static int getJobMatchPercentage(String userId, Job job) {
    // Simulated match percentage based on skills
    List<String> userSkills = ['Flutter', 'Dart', 'Firebase', 'Mobile Development', 'UI/UX'];
    
    int matchCount = 0;
    for (var skill in job.skills) {
      if (userSkills.contains(skill)) {
        matchCount++;
      }
    }
    
    int basePercentage = 0;
    if (job.skills.isNotEmpty) {
      basePercentage = (matchCount / job.skills.length * 100).round();
    }
    
    // Add some randomization for demonstration
    int randomFactor = (DateTime.now().millisecondsSinceEpoch % 15).toInt() - 5;
    int finalPercentage = basePercentage + randomFactor;
    
    // Ensure percentage is between 0 and 100
    return finalPercentage.clamp(0, 100);
  }
}
