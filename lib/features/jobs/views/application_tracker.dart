import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../models/job_model.dart';
import '../../../services/mock_data_service.dart';
import '../../../utils/responsive.dart';

class ApplicationTracker extends StatefulWidget {
  const ApplicationTracker({super.key});

  @override
  _ApplicationTrackerState createState() => _ApplicationTrackerState();
}

class _ApplicationTrackerState extends State<ApplicationTracker> {
  final List<JobApplication> _applications = MockDataService.getJobApplications();
  String _selectedFilter = 'All';

  List<JobApplication> get _filteredApplications {
    if (_selectedFilter == 'All') {
      return _applications;
    }
    return _applications.where((app) => app.status == _selectedFilter.toLowerCase()).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Applications'),
      ),
      body: ResponsiveLayout(
        mobile: _buildMobileLayout(),
        tablet: _buildTabletLayout(),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildFilterChips(),
        Expanded(
          child: _filteredApplications.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  itemCount: _filteredApplications.length,
                  itemBuilder: (context, index) {
                    return _buildApplicationCard(_filteredApplications[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      children: [
        Container(
          width: 250,
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter by Status',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              const SizedBox(height: 16),
              _buildFilterList(),
              const Divider(height: 32),
              const Text(
                'Application Stats',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              const SizedBox(height: 16),
              _buildStatsTile('Total Applications', '${_applications.length}'),
              _buildStatsTile(
                'Under Review',
                '${_applications.where((app) => app.status == 'under review').length}',
              ),
              _buildStatsTile(
                'Interviews',
                '${_applications.where((app) => app.status == 'interview').length}',
              ),
              _buildStatsTile(
                'Offers',
                '${_applications.where((app) => app.status == 'accepted').length}',
              ),
              _buildStatsTile(
                'Rejected',
                '${_applications.where((app) => app.status == 'rejected').length}',
              ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Showing ${_filteredApplications.length} Applications',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepGray,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Navigate to mock interview page
                      },
                      icon: const Icon(Icons.videocam),
                      label: const Text('Practice Interview'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _filteredApplications.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        itemCount: _filteredApplications.length,
                        itemBuilder: (context, index) {
                          return _buildApplicationCard(_filteredApplications[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChips() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            _buildFilterChip('All'),
            _buildFilterChip('Pending'),
            _buildFilterChip('Under Review'),
            _buildFilterChip('Interview'),
            _buildFilterChip('Accepted'),
            _buildFilterChip('Rejected'),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedFilter = label;
          });
        },
        backgroundColor: Colors.white,
        selectedColor: AppColors.softMint,
        checkmarkColor: AppColors.tealBlue,
        labelStyle: TextStyle(
          color: isSelected ? AppColors.tealBlue : AppColors.deepGray,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildFilterList() {
    return Column(
      children: [
        _buildFilterListTile('All'),
        _buildFilterListTile('Pending'),
        _buildFilterListTile('Under Review'),
        _buildFilterListTile('Interview'),
        _buildFilterListTile('Accepted'),
        _buildFilterListTile('Rejected'),
      ],
    );
  }

  Widget _buildFilterListTile(String label) {
    final isSelected = _selectedFilter == label;
    
    return ListTile(
      title: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppColors.tealBlue : AppColors.deepGray,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      leading: Icon(
        _getIconForStatus(label.toLowerCase()),
        color: isSelected ? AppColors.tealBlue : Colors.grey,
      ),
      selected: isSelected,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      selectedTileColor: AppColors.softMint.withOpacity(0.3),
      onTap: () {
        setState(() {
          _selectedFilter = label;
        });
      },
    );
  }

  Widget _buildStatsTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.deepGray.withOpacity(0.7),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.tealBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.search_off,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          const Text(
            'No applications found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.deepGray,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _selectedFilter != 'All'
                ? 'You don\'t have any ${_selectedFilter.toLowerCase()} applications'
                : 'Start applying to jobs to track your applications here',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.deepGray.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.work),
            label: const Text('Browse Jobs'),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationCard(JobApplication application) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        application.jobTitle,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      Text(
                        application.companyName,
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.deepGray.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                _buildStatusBadge(application.status),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: AppColors.deepGray.withOpacity(0.7),
                ),
                const SizedBox(width: 8),
                Text(
                  'Applied on ${application.appliedDate.day}/${application.appliedDate.month}/${application.appliedDate.year}',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.deepGray.withOpacity(0.7),
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.tealBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${application.matchPercentage}% Match',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.tealBlue,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(
                  Icons.description,
                  'Resume',
                  () {
                    // View resume
                  },
                ),
                _buildActionButton(
                  Icons.email,
                  'Cover Letter',
                  () {
                    // View cover letter
                  },
                ),
                _buildActionButton(
                  Icons.question_answer,
                  'Mock Test',
                  () {
                    // Navigate to mock test
                  },
                ),
                _buildActionButton(
                  Icons.more_horiz,
                  'More',
                  () {
                    _showMoreOptions(application);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color badgeColor;
    
    switch (status) {
      case 'pending':
        badgeColor = Colors.grey;
        break;
      case 'under review':
        badgeColor = Colors.blue;
        break;
      case 'interview':
        badgeColor = Colors.orange;
        break;
      case 'accepted':
        badgeColor = Colors.green;
        break;
      case 'rejected':
        badgeColor = AppColors.coral;
        break;
      default:
        badgeColor = Colors.grey;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: badgeColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: badgeColor, width: 1),
      ),
      child: Text(
        status.replaceAllMapped(
  RegExp(r'(?:^|\s)\w'),
  (match) => match.group(0)!.toUpperCase()
),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: badgeColor,
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(icon, color: AppColors.tealBlue),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.deepGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMoreOptions(JobApplication application) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.delete, color: AppColors.coral),
                title: const Text('Withdraw Application'),
                onTap: () {
                  Navigator.pop(context);
                  _showWithdrawConfirmation(application);
                },
              ),
              ListTile(
                leading: const Icon(Icons.edit, color: AppColors.tealBlue),
                title: const Text('Update Application'),
                onTap: () {
                  Navigator.pop(context);
                  // Show update dialog
                },
              ),
              ListTile(
                leading: const Icon(Icons.chat, color: AppColors.tealBlue),
                title: const Text('Contact Recruiter'),
                onTap: () {
                  Navigator.pop(context);
                  // Navigate to chat with recruiter
                },
              ),
              ListTile(
                leading: const Icon(Icons.calendar_today, color: AppColors.tealBlue),
                title: const Text('Schedule Interview Prep'),
                onTap: () {
                  Navigator.pop(context);
                  // Show interview prep scheduler
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showWithdrawConfirmation(JobApplication application) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Withdraw Application'),
        content: Text(
          'Are you sure you want to withdraw your application for ${application.jobTitle} at ${application.companyName}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _applications.remove(application);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Application withdrawn successfully'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.coral,
            ),
            child: const Text('Withdraw'),
          ),
        ],
      ),
    );
  }

  IconData _getIconForStatus(String status) {
    switch (status) {
      case 'all':
        return Icons.list;
      case 'pending':
        return Icons.hourglass_empty;
      case 'under review':
        return Icons.find_in_page;
      case 'interview':
        return Icons.people;
      case 'accepted':
        return Icons.check_circle;
      case 'rejected':
        return Icons.cancel;
      default:
        return Icons.help;
    }
  }
}
