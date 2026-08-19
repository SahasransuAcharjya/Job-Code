import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../models/resume_model.dart';
import '../../../services/mock_data_service.dart';
import '../../../services/ai_service.dart';
import '../../../services/pdf_service.dart';
import '../../../utils/responsive.dart';
import 'template_selector.dart';

class ResumeEditor extends StatefulWidget {
  final Resume? initialResume;

  const ResumeEditor({super.key, this.initialResume});

  @override
  _ResumeEditorState createState() => _ResumeEditorState();
}

class _ResumeEditorState extends State<ResumeEditor> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late Resume _resume;
  final _formKey = GlobalKey<FormState>();
  bool _showAIRecommendations = false;
  final List<AIResumeRecommendation> _aiRecommendations = MockDataService.getAIResumeRecommendations();
  bool _isExporting = false;

  // Personal Info Controllers
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _profileSummaryController = TextEditingController();

  // Education Controllers
  final List<Map<String, TextEditingController>> _educationControllers = [];

  // Experience Controllers
  final List<Map<String, TextEditingController>> _experienceControllers = [];

  // Skills Controller
  final TextEditingController _skillController = TextEditingController();
  final List<String> _skills = [];

  // Certifications Controller
  final TextEditingController _certificationNameController = TextEditingController();
  final TextEditingController _certificationIssuerController = TextEditingController();
  final TextEditingController _certificationDateController = TextEditingController();
  final List<ResumeCertification> _certifications = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _initializeResume();
  }

  void _initializeResume() {
    _resume = widget.initialResume ??
        Resume(
          id: '',
          userId: '1',
          templateName: 'Modern',
          fullName: 'John Smith',
          email: 'john.smith@example.com',
          phone: '(555) 123-4567',
          address: 'San Francisco, CA',
          profileSummary: 'Experienced software developer with a passion for creating user-friendly mobile applications.',
          education: [],
          experience: [],
          skills: ['Flutter', 'Dart', 'Firebase', 'REST APIs'],
          projects: [],
          certifications: [],
          languages: ['English', 'Spanish'],
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

    // Initialize controllers
    _fullNameController.text = _resume.fullName;
    _emailController.text = _resume.email;
    _phoneController.text = _resume.phone;
    _addressController.text = _resume.address;
    _profileSummaryController.text = _resume.profileSummary;

    // Add initial education
    _addEducation();

    // Add initial experience
    _addExperience();

    // Initialize skills
    _skills.addAll(_resume.skills);
    
    // Initialize certifications
    _certifications.addAll(_resume.certifications);
  }

  void _addEducation() {
    setState(() {
      _educationControllers.add({
        'institution': TextEditingController(),
        'degree': TextEditingController(),
        'fieldOfStudy': TextEditingController(),
        'startDate': TextEditingController(),
        'endDate': TextEditingController(),
        'gpa': TextEditingController(),
        'description': TextEditingController(),
      });
    });
  }

  void _removeEducation(int index) {
    setState(() {
      Map<String, TextEditingController> controllers = _educationControllers.removeAt(index);
      controllers.forEach((_, controller) => controller.dispose());
    });
  }

  void _addExperience() {
    setState(() {
      _experienceControllers.add({
        'company': TextEditingController(),
        'position': TextEditingController(),
        'location': TextEditingController(),
        'startDate': TextEditingController(),
        'endDate': TextEditingController(),
        'description': TextEditingController(),
      });
    });
  }

  void _removeExperience(int index) {
    setState(() {
      Map<String, TextEditingController> controllers = _experienceControllers.removeAt(index);
      controllers.forEach((_, controller) => controller.dispose());
    });
  }

  void _addSkill() {
    if (_skillController.text.isNotEmpty) {
      setState(() {
        _skills.add(_skillController.text);
        _skillController.clear();
      });
    }
  }

  void _removeSkill(int index) {
    setState(() {
      _skills.removeAt(index);
    });
  }

  void _addCertification() {
    if (_certificationNameController.text.isNotEmpty) {
      setState(() {
        _certifications.add(
          ResumeCertification(
            name: _certificationNameController.text,
            issuer: _certificationIssuerController.text,
            date: _certificationDateController.text,
            url: '',
          ),
        );
        _certificationNameController.clear();
        _certificationIssuerController.clear();
        _certificationDateController.clear();
      });
    }
  }

  void _removeCertification(int index) {
    setState(() {
      _certifications.removeAt(index);
    });
  }

  void _saveResume() {
    if (_formKey.currentState!.validate()) {
      // Update resume object
      _resume.fullName = _fullNameController.text;
      _resume.email = _emailController.text;
      _resume.phone = _phoneController.text;
      _resume.address = _addressController.text;
      _resume.profileSummary = _profileSummaryController.text;

      // Education
      _resume.education = _educationControllers.map((controllers) {
        return ResumeEducation(
          institution: controllers['institution']!.text,
          degree: controllers['degree']!.text,
          fieldOfStudy: controllers['fieldOfStudy']!.text,
          startDate: controllers['startDate']!.text,
          endDate: controllers['endDate']!.text,
          gpa: double.tryParse(controllers['gpa']!.text) ?? 0.0,
          description: controllers['description']!.text,
        );
      }).toList();

      // Experience
      _resume.experience = _experienceControllers.map((controllers) {
        return ResumeExperience(
          company: controllers['company']!.text,
          position: controllers['position']!.text,
          location: controllers['location']!.text,
          startDate: controllers['startDate']!.text,
          endDate: controllers['endDate']!.text,
          isCurrent: controllers['endDate']!.text.isEmpty,
          responsibilities: [controllers['description']!.text],
        );
      }).toList();

      // Skills and certifications
      _resume.skills = List.from(_skills);
      _resume.certifications = List.from(_certifications);
      _resume.updatedAt = DateTime.now();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Resume saved successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all required fields'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _exportPDF() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isExporting = true;
      });

      try {
        // Save the resume first
        _saveResume();

        // Export to PDF
        final pdfBytes = await PDFService.generateResumePDF(_resume, _resume.templateName);
        final filePath = await PDFService.savePDF(pdfBytes, '${_resume.fullName}_Resume');

        setState(() {
          _isExporting = false;
        });

        // Show success dialog
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('PDF Exported'),
            content: Text('Your resume has been exported to:\n$filePath'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  PDFService.sharePDF(filePath);
                },
                child: const Text('Share'),
              ),
            ],
          ),
        );
      } catch (e) {
        setState(() {
          _isExporting = false;
        });

        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error exporting PDF: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _changeTemplate() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(20),
          child: TemplateSelector(
            selectedTemplate: _resume.templateName,
            onSelect: (templateName) {
              setState(() {
                _resume.templateName = templateName;
              });
              Navigator.pop(context);
            },
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _profileSummaryController.dispose();
    _skillController.dispose();
    _certificationNameController.dispose();
    _certificationIssuerController.dispose();
    _certificationDateController.dispose();

    for (var controllers in _educationControllers) {
      controllers.forEach((_, controller) => controller.dispose());
    }

    for (var controllers in _experienceControllers) {
      controllers.forEach((_, controller) => controller.dispose());
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Builder'),
        actions: [
          IconButton(
            icon: const Icon(Icons.remove_red_eye),
            tooltip: 'Preview',
            onPressed: () {
              // Show preview
            },
          ),
          IconButton(
            icon: const Icon(Icons.format_paint),
            tooltip: 'Change Template',
            onPressed: _changeTemplate,
          ),
          IconButton(
            icon: const Icon(Icons.lightbulb),
            tooltip: 'AI Recommendations',
            onPressed: () {
              setState(() {
                _showAIRecommendations = !_showAIRecommendations;
              });
            },
            color: _showAIRecommendations ? AppColors.coral : null,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Personal Info'),
            Tab(text: 'Education'),
            Tab(text: 'Experience'),
            Tab(text: 'Skills'),
            Tab(text: 'Certifications'),
          ],
        ),
      ),
      body: Form(
        key: _formKey,
        child: ResponsiveLayout(
          mobile: _buildMobileLayout(),
          tablet: _buildTabletLayout(),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'btn1',
            onPressed: _saveResume,
            backgroundColor: AppColors.tealBlue,
            child: const Icon(Icons.save),
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            heroTag: 'btn2',
            onPressed: _exportPDF,
            backgroundColor: AppColors.coral,
            child: _isExporting
                ? const CircularProgressIndicator(color: Colors.white)
                : const Icon(Icons.picture_as_pdf),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Row(
      children: [
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildPersonalInfoTab(),
              _buildEducationTab(),
              _buildExperienceTab(),
              _buildSkillsTab(),
              _buildCertificationsTab(),
            ],
          ),
        ),
        if (_showAIRecommendations)
          Container(
            width: MediaQuery.of(context).size.width * 0.7,
            color: AppColors.softMint.withOpacity(0.1),
            child: _buildAIRecommendationsPanel(),
          ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildPersonalInfoTab(),
              _buildEducationTab(),
              _buildExperienceTab(),
              _buildSkillsTab(),
              _buildCertificationsTab(),
            ],
          ),
        ),
        if (_showAIRecommendations)
          Expanded(
            flex: 1,
            child: Container(
              color: AppColors.softMint.withOpacity(0.1),
              child: _buildAIRecommendationsPanel(),
            ),
          ),
      ],
    );
  }

  Widget _buildPersonalInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Personal Information',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.deepGray,
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _fullNameController,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              prefixIcon: Icon(Icons.person),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your full name';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email';
              }
              if (!value.contains('@')) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _phoneController,
            decoration: const InputDecoration(
              labelText: 'Phone',
              prefixIcon: Icon(Icons.phone),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your phone number';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _addressController,
            decoration: const InputDecoration(
              labelText: 'Address',
              prefixIcon: Icon(Icons.location_on),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your address';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _profileSummaryController,
            decoration: const InputDecoration(
              labelText: 'Professional Summary',
              prefixIcon: Icon(Icons.description),
              alignLabelWithHint: true,
            ),
            maxLines: 5,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a professional summary';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEducationTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Education',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              ElevatedButton.icon(
                onPressed: _addEducation,
                icon: const Icon(Icons.add),
                label: const Text('Add Education'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _educationControllers.length,
            itemBuilder: (context, index) {
              Map<String, TextEditingController> controllers = _educationControllers[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Education ${index + 1}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepGray,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: AppColors.coral),
                            onPressed: () => _removeEducation(index),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers['institution'],
                        decoration: const InputDecoration(
                          labelText: 'Institution',
                          prefixIcon: Icon(Icons.school),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the institution';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers['degree'],
                        decoration: const InputDecoration(
                          labelText: 'Degree',
                          prefixIcon: Icon(Icons.book),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the degree';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers['fieldOfStudy'],
                        decoration: const InputDecoration(
                          labelText: 'Field of Study',
                          prefixIcon: Icon(Icons.category),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the field of study';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: controllers['startDate'],
                              decoration: const InputDecoration(
                                labelText: 'Start Date',
                                prefixIcon: Icon(Icons.calendar_today),
                                hintText: 'MM/YYYY',
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: controllers['endDate'],
                              decoration: const InputDecoration(
                                labelText: 'End Date (or Expected)',
                                prefixIcon: Icon(Icons.calendar_today),
                                hintText: 'MM/YYYY',
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers['gpa'],
                        decoration: const InputDecoration(
                          labelText: 'GPA',
                          prefixIcon: Icon(Icons.grade),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers['description'],
                        decoration: const InputDecoration(
                          labelText: 'Description (Optional)',
                          prefixIcon: Icon(Icons.description),
                          alignLabelWithHint: true,
                        ),
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Work Experience',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              ElevatedButton.icon(
                onPressed: _addExperience,
                icon: const Icon(Icons.add),
                label: const Text('Add Experience'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _experienceControllers.length,
            itemBuilder: (context, index) {
              Map<String, TextEditingController> controllers = _experienceControllers[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Experience ${index + 1}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepGray,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: AppColors.coral),
                            onPressed: () => _removeExperience(index),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers['company'],
                        decoration: const InputDecoration(
                          labelText: 'Company',
                          prefixIcon: Icon(Icons.business),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the company';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers['position'],
                        decoration: const InputDecoration(
                          labelText: 'Position',
                          prefixIcon: Icon(Icons.work),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the position';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers['location'],
                        decoration: const InputDecoration(
                          labelText: 'Location',
                          prefixIcon: Icon(Icons.location_on),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the location';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: controllers['startDate'],
                              decoration: const InputDecoration(
                                labelText: 'Start Date',
                                prefixIcon: Icon(Icons.calendar_today),
                                hintText: 'MM/YYYY',
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: controllers['endDate'],
                              decoration: const InputDecoration(
                                labelText: 'End Date (or Present)',
                                prefixIcon: Icon(Icons.calendar_today),
                                hintText: 'MM/YYYY or Present',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers['description'],
                        decoration: const InputDecoration(
                          labelText: 'Responsibilities & Achievements',
                          prefixIcon: Icon(Icons.description),
                          alignLabelWithHint: true,
                          hintText: 'Describe your roles, responsibilities, and key achievements',
                        ),
                        maxLines: 5,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please describe your responsibilities';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Skills',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.deepGray,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _skillController,
                  decoration: const InputDecoration(
                    labelText: 'Add Skill',
                    prefixIcon: Icon(Icons.add_circle),
                    hintText: 'e.g., Flutter, Project Management',
                  ),
                  onFieldSubmitted: (value) {
                    if (value.isNotEmpty) {
                      setState(() {
                        _skills.add(value);
                        _skillController.clear();
                      });
                    }
                  },
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: _addSkill,
                child: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Your Skills:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.deepGray,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(_skills.length, (index) {
              return Chip(
                label: Text(_skills[index]),
                backgroundColor: AppColors.softMint,
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () => _removeSkill(index),
              );
            }),
          ),
          
          if (_skills.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'No skills added yet. Add your first skill.',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCertificationsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Certifications',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.deepGray,
            ),
          ),
          const SizedBox(height: 20),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _certificationNameController,
                    decoration: const InputDecoration(
                      labelText: 'Certification Name',
                      prefixIcon: Icon(Icons.workspace_premium),
                      hintText: 'e.g., AWS Certified Developer',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _certificationIssuerController,
                    decoration: const InputDecoration(
                      labelText: 'Issuing Organization',
                      prefixIcon: Icon(Icons.business),
                      hintText: 'e.g., Amazon Web Services',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _certificationDateController,
                    decoration: const InputDecoration(
                      labelText: 'Issue Date',
                      prefixIcon: Icon(Icons.calendar_today),
                      hintText: 'MM/YYYY',
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _addCertification,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Certification'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Your Certifications:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.deepGray,
            ),
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _certifications.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.workspace_premium, color: AppColors.tealBlue),
                  title: Text(_certifications[index].name),
                  subtitle: Text(
                    '${_certifications[index].issuer} • ${_certifications[index].date}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: AppColors.coral),
                    onPressed: () => _removeCertification(index),
                  ),
                ),
              );
            },
          ),
          if (_certifications.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'No certifications added yet.',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAIRecommendationsPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: AppColors.tealBlue,
          child: Row(
            children: [
              const Icon(Icons.lightbulb, color: Colors.white),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AI Recommendations',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Enhance your resume with AI-powered suggestions',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () {
                  setState(() {
                    _showAIRecommendations = false;
                  });
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _aiRecommendations.length,
            itemBuilder: (context, index) {
              final recommendation = _aiRecommendations[index];
              return Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.coral.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.auto_awesome,
                              color: AppColors.coral,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Improve your ${recommendation.section}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepGray,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Current Content:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          recommendation.currentContent,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.deepGray.withOpacity(0.8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Suggestion:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.softMint.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          recommendation.suggestion,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.deepGray,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Why it works: ${recommendation.reason}',
                        style: TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          color: AppColors.deepGray.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                            onPressed: () {
                              // Apply recommendation
                              switch (recommendation.section) {
                                case 'Summary':
                                  _profileSummaryController.text = recommendation.suggestion;
                                  break;
                                case 'Experience':
                                  if (_experienceControllers.isNotEmpty) {
                                    _experienceControllers[0]['description']!.text = recommendation.suggestion;
                                  }
                                  break;
                                case 'Skills':
                                  // Parse and add skills
                                  setState(() {
                                    _skills.clear();
                                    _skills.addAll(recommendation.suggestion.split(', '));
                                  });
                                  break;
                              }
                            },
                            child: const Text('Apply Suggestion'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
