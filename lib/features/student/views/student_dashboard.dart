import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../models/user_model.dart';
import '../../../services/mock_data_service.dart';
import '../../../utils/responsive.dart';
import '../../../utils/extensions.dart';
import '../../resume_builder/views/resume_editor.dart';
import '../../jobs/views/job_listing.dart';
import '../../chat/views/chat_list.dart';
import '../views/posts_section.dart';
import '../../settings/views/settings_screen.dart';
import '../../../models/job_model.dart';
import '../../../utils/app_image.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  _StudentDashboardState createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int _selectedIndex = 0;
  final StudentProfile _studentProfile = MockDataService.getStudentProfiles().first;
  final List<Job> _recentJobs = MockDataService.getJobs().take(3).toList();

  final List<Widget> _pages = [
    _StudentDashboardHome(),
    JobListing(),
    const ResumeEditor(),
    ChatList(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0 ? AppBar(
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // Show notifications
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildProfileDropdown(context),
          ),
        ],
      ) : null,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.tealBlue,
        unselectedItemColor: AppColors.deepGray,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: 'Jobs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description),
            label: 'Resume',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildProfileDropdown(BuildContext context) {
    return PopupMenuButton<String>(
      offset: const Offset(0, 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      icon: SafeAvatar(
        imageUrl: _studentProfile.photoUrl,
        name: _studentProfile.name,
        radius: 18,
      ),
      itemBuilder: (BuildContext context) => [
        const PopupMenuItem<String>(
          value: 'profile',
          child: Row(
            children: [
              Icon(Icons.person, color: AppColors.tealBlue),
              SizedBox(width: 8),
              Text('My Profile'),
            ],
          ),
        ),
        const PopupMenuItem<String>(
          value: 'applications',
          child: Row(
            children: [
              Icon(Icons.assignment, color: AppColors.tealBlue),
              SizedBox(width: 8),
              Text('My Applications'),
            ],
          ),
        ),
        const PopupMenuItem<String>(
          value: 'settings',
          child: Row(
            children: [
              Icon(Icons.settings, color: AppColors.tealBlue),
              SizedBox(width: 8),
              Text('Settings'),
            ],
          ),
        ),
        const PopupMenuDivider(),
        const PopupMenuItem<String>(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout, color: AppColors.coral),
              SizedBox(width: 8),
              Text('Logout'),
            ],
          ),
        ),
      ],
      onSelected: (String value) {
        if (value == 'logout') {
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        } else if (value == 'settings') {
          setState(() {
            _selectedIndex = 4;
          });
        }
      },
    );
  }
}

class _StudentDashboardHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final StudentProfile studentProfile = MockDataService.getStudentProfiles().first;
    final List<Job> recommendedJobs = MockDataService.getJobs().take(3).toList();

    return ResponsiveLayout(
      mobile: _buildMobileLayout(context, studentProfile, recommendedJobs),
      tablet: _buildTabletLayout(context, studentProfile, recommendedJobs),
    );
  }

  Widget _buildMobileLayout(BuildContext context, StudentProfile profile, List<Job> jobs) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeCard(context, profile),
            const SizedBox(height: 24),
            _buildProfileCompletionCard(profile),
            const SizedBox(height: 24),
            _buildRecommendedJobsSection(context, jobs),
            const SizedBox(height: 24),
            _buildQuickActionsCard(),
            const SizedBox(height: 24),
            _buildPostsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context, StudentProfile profile, List<Job> jobs) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: _buildWelcomeCard(context, profile),
                ),
                const SizedBox(width: 24),
                Expanded(
                  flex: 1,
                  child: _buildProfileCompletionCard(profile),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildRecommendedJobsSection(context, jobs),
                      const SizedBox(height: 24),
                      _buildPostsSection(),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  flex: 1,
                  child: _buildQuickActionsCard(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard(BuildContext context, StudentProfile profile) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SafeAvatar(
                  radius: 30,
                  imageUrl: profile.photoUrl,
                  name: profile.name,
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back,',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.deepGray.withOpacity(0.8),
                        ),
                      ),
                      Text(
                        profile.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      Text(
                        profile.university,
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.deepGray.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  icon: Icons.description,
                  label: 'Resume',
                  value: 'Completed',
                  color: Colors.green,
                ),
                _buildStatItem(
                  icon: Icons.send,
                  label: 'Applications',
                  value: '3',
                  color: AppColors.tealBlue,
                ),
                _buildStatItem(
                  icon: Icons.verified,
                  label: 'Skills Verified',
                  value: '8',
                  color: Colors.amber,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: color,
            size: 28,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.deepGray,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.deepGray.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCompletionCard(StudentProfile profile) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profile Completion',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.deepGray,
              ),
            ),
            const SizedBox(height: 20),
            LinearProgressIndicator(
              value: profile.profileCompletionPercentage / 100,
              backgroundColor: AppColors.softMint.withOpacity(0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.tealBlue),
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${profile.profileCompletionPercentage}% Complete',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.tealBlue,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // Navigate to profile edit screen
                  },
                  child: const Text('Complete Profile'),
                ),
              ],
            ),
            const Divider(),
            _buildCompletionItem(
              'Add your skills',
              profile.skills.isNotEmpty,
            ),
            _buildCompletionItem(
              'Upload profile picture',
              profile.photoUrl.isNotEmpty,
            ),
            _buildCompletionItem(
              'Add education details',
              profile.education.isNotEmpty,
            ),
            _buildCompletionItem(
              'Add work experience',
              profile.experience.isNotEmpty,
            ),
            _buildCompletionItem(
              'Complete your bio',
              profile.about.length > 50,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletionItem(String text, bool isCompleted) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(
            isCompleted ? Icons.check_circle : Icons.circle_outlined,
            color: isCompleted ? Colors.green : Colors.grey,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: isCompleted ? AppColors.deepGray : Colors.grey,
                decoration: isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedJobsSection(BuildContext context, List<Job> jobs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recommended for You',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.deepGray,
              ),
            ),
            TextButton(
              onPressed: () {
                // Navigate to all jobs
              },
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: jobs.length,
          itemBuilder: (context, index) {
            final job = jobs[index];
            return Card(
              elevation: 1,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SafeImage(
                            imagePath: job.companyLogoUrl,
                            width: 50,
                            height: 50,
                            fit: BoxFit.contain,
                            fallbackIcon: Icons.business,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                job.title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.deepGray,
                                ),
                              ),
                              Text(
                                job.company,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.deepGray.withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.tealBlue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '87% Match',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.tealBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildJobTag(Icons.location_on, job.location),
                        const SizedBox(width: 16),
                        _buildJobTag(Icons.work, job.employmentType),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              // View job details
                            },
                            child: const Text('View Details'),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              // Apply for job
                            },
                            child: const Text('Apply Now'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildJobTag(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 16,
          color: AppColors.deepGray.withOpacity(0.7),
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.deepGray.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActionsCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.deepGray,
              ),
            ),
            const SizedBox(height: 20),
            _buildQuickActionItem(
              icon: Icons.edit_document,
              color: AppColors.tealBlue,
              title: 'Update Resume',
              description: 'Keep your resume up to date',
              onTap: () {
                // Navigate to resume builder
              },
            ),
            _buildQuickActionItem(
              icon: Icons.quiz,
              color: Colors.orange,
              title: 'Take Mock Tests',
              description: 'Practice for interviews',
              onTap: () {
                // Navigate to mock tests
              },
            ),
            _buildQuickActionItem(
              icon: Icons.group,
              color: Colors.purple,
              title: 'Connect with Peers',
              description: 'Expand your network',
              onTap: () {
                // Navigate to connections
              },
            ),
            _buildQuickActionItem(
              icon: Icons.workspace_premium,
              color: Colors.green,
              title: 'Add Certifications',
              description: 'Showcase your achievements',
              onTap: () {
                // Navigate to certifications
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionItem({
    required IconData icon,
    required Color color,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: color,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepGray,
                      ),
                    ),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.deepGray.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.deepGray.withOpacity(0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Posts',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.deepGray,
              ),
            ),
            TextButton(
              onPressed: () {
                // Navigate to all posts
              },
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const PostsSection(showCreatePost: false),
      ],
    );
  }
}
