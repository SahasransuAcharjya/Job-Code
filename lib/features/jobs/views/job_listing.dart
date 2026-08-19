import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../models/job_model.dart';
import '../../../services/mock_data_service.dart';
import '../../../services/ai_service.dart';
import '../../../utils/responsive.dart';
import '../../jobs/views/application_tracker.dart';
import '../../../utils/app_image.dart';

class JobListing extends StatefulWidget {
  const JobListing({super.key});

  @override
  _JobListingState createState() => _JobListingState();
}

class _JobListingState extends State<JobListing> {
  final List<Job> _allJobs = MockDataService.getJobs();
  List<Job> _filteredJobs = [];
  final TextEditingController _searchController = TextEditingController();

  String _selectedLocation = 'All Locations';
  String _selectedJobType = 'All Types';
  String _selectedExperience = 'All Levels';
  RangeValues _salaryRange = const RangeValues(0, 200000);
  bool _showOnlyRemote = false;

  @override
  void initState() {
    super.initState();
    _filteredJobs = List.from(_allJobs);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    setState(() {
      _filteredJobs = _allJobs.where((job) {
        // Search query filter
        if (_searchController.text.isNotEmpty) {
          final String searchQuery = _searchController.text.toLowerCase();
          final bool matchesTitle = job.title.toLowerCase().contains(searchQuery);
          final bool matchesCompany = job.company.toLowerCase().contains(searchQuery);
          final bool matchesSkills = job.skills.any((skill) => skill.toLowerCase().contains(searchQuery));
          
          if (!(matchesTitle || matchesCompany || matchesSkills)) {
            return false;
          }
        }

        // Location filter
        if (_selectedLocation != 'All Locations' && job.location != _selectedLocation) {
          return false;
        }

        // Job type filter
        if (_selectedJobType != 'All Types' && job.employmentType != _selectedJobType) {
          return false;
        }

        // Experience level filter
        if (_selectedExperience != 'All Levels' && job.experienceLevel != _selectedExperience) {
          return false;
        }

        // Salary range filter
        if (job.salaryMin < _salaryRange.start || job.salaryMax > _salaryRange.end) {
          return false;
        }

        // Remote filter
        if (_showOnlyRemote && !job.remote) {
          return false;
        }

        return true;
      }).toList();
    });
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _selectedLocation = 'All Locations';
      _selectedJobType = 'All Types';
      _selectedExperience = 'All Levels';
      _salaryRange = const RangeValues(0, 200000);
      _showOnlyRemote = false;
      _filteredJobs = List.from(_allJobs);
    });
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: const EdgeInsets.all(20),
              height: MediaQuery.of(context).size.height * 0.7,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Filter Jobs',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Location',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepGray,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: _selectedLocation,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.location_on),
                            ),
                            items: [
                              'All Locations',
                              'Mountain View, CA',
                              'Redmond, WA',
                              'Seattle, WA',
                              'Cupertino, CA',
                              'Los Gatos, CA',
                            ].map((location) {
                              return DropdownMenuItem<String>(
                                value: location,
                                child: Text(location),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setModalState(() {
                                _selectedLocation = value!;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Job Type',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepGray,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: _selectedJobType,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.work),
                            ),
                            items: [
                              'All Types',
                              'Full-time',
                              'Part-time',
                              'Contract',
                              'Internship',
                            ].map((type) {
                              return DropdownMenuItem<String>(
                                value: type,
                                child: Text(type),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setModalState(() {
                                _selectedJobType = value!;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Experience Level',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepGray,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: _selectedExperience,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.trending_up),
                            ),
                            items: [
                              'All Levels',
                              'Entry-level',
                              'Mid-level',
                              'Senior',
                              'Executive',
                            ].map((level) {
                              return DropdownMenuItem<String>(
                                value: level,
                                child: Text(level),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setModalState(() {
                                _selectedExperience = value!;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Salary Range',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepGray,
                            ),
                          ),
                          const SizedBox(height: 8),
                          RangeSlider(
                            values: _salaryRange,
                            min: 0,
                            max: 200000,
                            divisions: 20,
                            labels: RangeLabels(
                              '\$${_salaryRange.start.round()}',
                              '\$${_salaryRange.end.round()}',
                            ),
                            onChanged: (values) {
                              setModalState(() {
                                _salaryRange = values;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          SwitchListTile(
                            title: const Text('Remote Only'),
                            value: _showOnlyRemote,
                            activeColor: AppColors.tealBlue,
                            onChanged: (value) {
                              setModalState(() {
                                _showOnlyRemote = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            _resetFilters();
                            Navigator.pop(context);
                          },
                          child: const Text('Reset'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _applyFilters();
                            Navigator.pop(context);
                          },
                          child: const Text('Apply Filters'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showJobDetails(Job job) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        // Calculate match percentage
        int matchPercentage = AIService.getJobMatchPercentage('1', job);
        
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      job.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepGray,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SafeImage(
                      imagePath: job.companyLogoUrl,
                      width: 60,
                      height: 60,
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
                          job.company,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.deepGray,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 16,
                              color: AppColors.deepGray.withOpacity(0.7),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              job.location,
                              style: TextStyle(
                                color: AppColors.deepGray.withOpacity(0.7),
                              ),
                            ),
                            if (job.remote) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.tealBlue.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'Remote',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.tealBlue,
                                  ),
                                ),
                              ),
                            ],
                          ],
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
                    child: Text(
                      '$matchPercentage% Match',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.tealBlue,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  _buildJobInfoTag(Icons.work, job.employmentType),
                  const SizedBox(width: 16),
                  _buildJobInfoTag(
                    Icons.attach_money,
                    '\$${job.salaryMin ~/ 1000}k - \$${job.salaryMax ~/ 1000}k',
                  ),
                  const SizedBox(width: 16),
                  _buildJobInfoTag(Icons.access_time, '${job.applicants} applicants'),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        job.description,
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.deepGray,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Requirements',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: job.requirements.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('• ', style: TextStyle(fontSize: 16)),
                                Expanded(
                                  child: Text(
                                    job.requirements[index],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: AppColors.deepGray,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Responsibilities',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: job.responsibilities.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('• ', style: TextStyle(fontSize: 16)),
                                Expanded(
                                  child: Text(
                                    job.responsibilities[index],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: AppColors.deepGray,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Required Skills',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: job.skills.map((skill) {
                          return Chip(
                            label: Text(skill),
                            backgroundColor: AppColors.softMint,
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Additional Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildInfoItem('Industry', job.industry),
                      _buildInfoItem('Experience Level', job.experienceLevel),
                      _buildInfoItem('Education', job.educationLevel),
                      _buildInfoItem('Posted On', '${job.postedDate.day}/${job.postedDate.month}/${job.postedDate.year}'),
                      _buildInfoItem('Application Deadline', '${job.deadline.day}/${job.deadline.month}/${job.deadline.year}'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Show apply dialog
                    _showApplyDialog(job);
                  },
                  child: const Text('Apply Now'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showApplyDialog(Job job) {
    final coverLetterController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Apply to ${job.title}'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your resume will be automatically attached.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.deepGray,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: coverLetterController,
                    decoration: const InputDecoration(
                      labelText: 'Cover Letter',
                      alignLabelWithHint: true,
                      hintText: 'Explain why you\'re a good fit for this role...',
                    ),
                    maxLines: 5,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a cover letter';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  
                  // Show success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Application submitted successfully!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  
                  // Navigate to applications tracker
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ApplicationTracker()),
                  );
                }
              },
              child: const Text('Submit Application'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildJobInfoTag(IconData icon, String text) {
    return Row(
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

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color: AppColors.deepGray.withOpacity(0.7),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.deepGray,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Search'),
        actions: [
          IconButton(
            icon: const Icon(Icons.track_changes),
            tooltip: 'View Applications',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ApplicationTracker()),
              );
            },
          ),
        ],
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
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search jobs, skills, companies...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      _applyFilters();
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onSubmitted: (value) {
                  _applyFilters();
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _showFilterDialog,
                      icon: const Icon(Icons.filter_list),
                      label: const Text('Filter'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.softMint,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_filteredJobs.length} jobs',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepGray,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: _filteredJobs.isEmpty
              ? Center(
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
                        'No jobs match your search criteria',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _resetFilters,
                        child: const Text('Reset Filters'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: _filteredJobs.length,
                  itemBuilder: (context, index) {
                    final job = _filteredJobs[index];
                    final matchPercentage = AIService.getJobMatchPercentage('1', job);
                    
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: InkWell(
                        onTap: () => _showJobDetails(job),
                        borderRadius: BorderRadius.circular(12),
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
                                    child: Text(
                                      '$matchPercentage% Match',
                                      style: const TextStyle(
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
                                  if (job.remote) ...[
                                    const SizedBox(width: 16),
                                    _buildJobTag(Icons.wifi_tethering, 'Remote'),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 12),
                              _buildJobTag(
                                Icons.attach_money,
                                '\$${job.salaryMin ~/ 1000}k - \$${job.salaryMax ~/ 1000}k',
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Posted ${DateTime.now().difference(job.postedDate).inDays} days ago · ${job.applicants} applicants',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.deepGray.withOpacity(0.7),
                                      ),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () => _showJobDetails(job),
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 8,
                                      ),
                                    ),
                                    child: const Text('View'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      children: [
        // Filter Panel
        Container(
          width: 300,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search jobs, skills, companies...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      _applyFilters();
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onSubmitted: (value) {
                  _applyFilters();
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Filters',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Location',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedLocation,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                ),
                items: [
                  'All Locations',
                  'Mountain View, CA',
                  'Redmond, WA',
                  'Seattle, WA',
                  'Cupertino, CA',
                  'Los Gatos, CA',
                ].map((location) {
                  return DropdownMenuItem<String>(
                    value: location,
                    child: Text(location),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedLocation = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Job Type',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedJobType,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.work),
                ),
                items: [
                  'All Types',
                  'Full-time',
                  'Part-time',
                  'Contract',
                  'Internship',
                ].map((type) {
                  return DropdownMenuItem<String>(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedJobType = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Experience Level',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedExperience,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.trending_up),
                ),
                items: [
                  'All Levels',
                  'Entry-level',
                  'Mid-level',
                  'Senior',
                  'Executive',
                ].map((level) {
                  return DropdownMenuItem<String>(
                    value: level,
                    child: Text(level),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedExperience = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Salary Range',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              const SizedBox(height: 8),
              RangeSlider(
                values: _salaryRange,
                min: 0,
                max: 200000,
                divisions: 20,
                labels: RangeLabels(
                  '\$${_salaryRange.start.round()}',
                  '\$${_salaryRange.end.round()}',
                ),
                onChanged: (values) {
                  setState(() {
                    _salaryRange = values;
                  });
                },
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Remote Only'),
                value: _showOnlyRemote,
                activeColor: AppColors.tealBlue,
                onChanged: (value) {
                  setState(() {
                    _showOnlyRemote = value;
                  });
                },
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _resetFilters,
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _applyFilters,
                      child: const Text('Apply'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Job Listing
        Expanded(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_filteredJobs.length} Jobs Found',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepGray,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ApplicationTracker()),
                        );
                      },
                      icon: const Icon(Icons.track_changes),
                      label: const Text('View Applications'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _filteredJobs.isEmpty
                    ? Center(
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
                              'No jobs match your search criteria',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: _resetFilters,
                              child: const Text('Reset Filters'),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: _filteredJobs.length,
                        itemBuilder: (context, index) {
                          final job = _filteredJobs[index];
                          final matchPercentage = AIService.getJobMatchPercentage('1', job);
                          
                          return Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: InkWell(
                              onTap: () => _showJobDetails(job),
                              borderRadius: BorderRadius.circular(12),
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: SafeImage(
                                        imagePath: job.companyLogoUrl,
                                        width: 60,
                                        height: 60,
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
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              _buildJobTag(Icons.location_on, job.location),
                                              const SizedBox(width: 16),
                                              _buildJobTag(Icons.work, job.employmentType),
                                              if (job.remote) ...[
                                                const SizedBox(width: 16),
                                                _buildJobTag(Icons.wifi_tethering, 'Remote'),
                                              ],
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          _buildJobTag(
                                            Icons.attach_money,
                                            '\$${job.salaryMin ~/ 1000}k - \$${job.salaryMax ~/ 1000}k',
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            'Posted ${DateTime.now().difference(job.postedDate).inDays} days ago · ${job.applicants} applicants',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: AppColors.deepGray.withOpacity(0.7),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.tealBlue.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            '$matchPercentage% Match',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.tealBlue,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        ElevatedButton(
                                          onPressed: () => _showJobDetails(job),
                                          style: ElevatedButton.styleFrom(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 8,
                                            ),
                                          ),
                                          child: const Text('View'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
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
}
