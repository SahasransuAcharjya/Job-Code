import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../models/user_model.dart';
import '../../../utils/responsive.dart';

class ProfileCreation extends StatefulWidget {
  const ProfileCreation({super.key});

  @override
  _ProfileCreationState createState() => _ProfileCreationState();
}

class _ProfileCreationState extends State<ProfileCreation> {
  final _formKey = GlobalKey<FormState>();
  
  // Personal Info
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _aboutController = TextEditingController();
  
  // Education
  final _universityController = TextEditingController();
  final _degreeController = TextEditingController();
  final _majorController = TextEditingController();
  final _gpaController = TextEditingController();
  DateTime _graduationDate = DateTime.now().add(const Duration(days: 365));
  
  // Skills
  final List<String> _selectedSkills = [];
  final List<String> _availableSkills = [
    'Flutter', 'Dart', 'Java', 'Python', 'JavaScript',
    'C++', 'Swift', 'Kotlin', 'React', 'Angular',
    'Node.js', 'Firebase', 'AWS', 'GCP', 'Azure',
    'Machine Learning', 'Data Science', 'UI/UX Design',
    'Project Management', 'Agile', 'Scrum'
  ];
  
  // Certifications
  final List<String> _certifications = [];
  final _certificationController = TextEditingController();
  
  int _currentStep = 0;
  
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _aboutController.dispose();
    _universityController.dispose();
    _degreeController.dispose();
    _majorController.dispose();
    _gpaController.dispose();
    _certificationController.dispose();
    super.dispose();
  }
  
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // In a real app, we would save the profile data
      // Here we just show a success message and navigate back
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile created successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      
      // Navigate back
      Navigator.pop(context);
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Your Profile'),
      ),
      body: ResponsiveLayout(
        mobile: _buildMobileLayout(),
        tablet: _buildTabletLayout(),
      ),
    );
  }
  
  Widget _buildMobileLayout() {
    return Form(
      key: _formKey,
      child: Stepper(
        type: StepperType.vertical,
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep < 3) {
            setState(() {
              _currentStep += 1;
            });
          } else {
            _submitForm();
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() {
              _currentStep -= 1;
            });
          }
        },
        steps: [
          Step(
            title: const Text('Personal Information'),
            content: _buildPersonalInfoForm(),
            isActive: _currentStep >= 0,
          ),
          Step(
            title: const Text('Education'),
            content: _buildEducationForm(),
            isActive: _currentStep >= 1,
          ),
          Step(
            title: const Text('Skills'),
            content: _buildSkillsForm(),
            isActive: _currentStep >= 2,
          ),
          Step(
            title: const Text('Certifications'),
            content: _buildCertificationsForm(),
            isActive: _currentStep >= 3,
          ),
        ],
        controlsBuilder: (context, details) {
          return Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: details.onStepContinue,
                  child: Text(_currentStep < 3 ? 'Continue' : 'Submit'),
                ),
                if (_currentStep > 0) ...[
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: details.onStepCancel,
                    child: const Text('Back'),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildTabletLayout() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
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
                      const SizedBox(height: 24),
                      _buildPersonalInfoForm(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Education',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepGray,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildEducationForm(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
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
                            const SizedBox(height: 24),
                            _buildSkillsForm(),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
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
                            const SizedBox(height: 24),
                            _buildCertificationsForm(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Center(
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 16,
                    ),
                  ),
                  child: const Text(
                    'Create Profile',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildPersonalInfoForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _nameController,
          decoration: const InputDecoration(
            labelText: 'Full Name',
            prefixIcon: Icon(Icons.person),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your name';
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
            labelText: 'Phone Number',
            prefixIcon: Icon(Icons.phone),
          ),
          keyboardType: TextInputType.phone,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your phone number';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _aboutController,
          decoration: const InputDecoration(
            labelText: 'About Me',
            prefixIcon: Icon(Icons.info),
            alignLabelWithHint: true,
          ),
          maxLines: 4,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please tell us about yourself';
            }
            return null;
          },
        ),
      ],
    );
  }
  
  Widget _buildEducationForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _universityController,
          decoration: const InputDecoration(
            labelText: 'University/Institution',
            prefixIcon: Icon(Icons.school),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your university';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _degreeController,
          decoration: const InputDecoration(
            labelText: 'Degree',
            prefixIcon: Icon(Icons.book),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your degree';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _majorController,
          decoration: const InputDecoration(
            labelText: 'Major/Field of Study',
            prefixIcon: Icon(Icons.category),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your major';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _gpaController,
          decoration: const InputDecoration(
            labelText: 'GPA',
            prefixIcon: Icon(Icons.grade),
          ),
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your GPA';
            }
            try {
              double gpa = double.parse(value);
              if (gpa < 0 || gpa > 4.0) {
                return 'GPA must be between 0 and 4.0';
              }
            } catch (e) {
              return 'Please enter a valid GPA';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Expected Graduation Date',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.deepGray,
              ),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: _graduationDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
                );
                if (picked != null && picked != _graduationDate) {
                  setState(() {
                    _graduationDate = picked;
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, color: Colors.grey),
                    const SizedBox(width: 12),
                    Text(
                      "${_graduationDate.month}/${_graduationDate.day}/${_graduationDate.year}",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildSkillsForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _availableSkills.map((skill) {
            final isSelected = _selectedSkills.contains(skill);
            return FilterChip(
              label: Text(skill),
              selected: isSelected,
              selectedColor: AppColors.softMint,
              checkmarkColor: AppColors.tealBlue,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedSkills.add(skill);
                  } else {
                    _selectedSkills.remove(skill);
                  }
                });
              },
            );
          }).toList(),
        ),
        if (_selectedSkills.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 16.0),
            child: Text(
              'Please select at least one skill',
              style: TextStyle(
                color: Colors.red,
                fontSize: 12,
              ),
            ),
          ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Add custom skill',
            hintText: 'Enter a skill not listed above',
            prefixIcon: Icon(Icons.add),
            suffixIcon: Icon(Icons.send),
          ),
          onFieldSubmitted: (value) {
            if (value.isNotEmpty) {
              setState(() {
                if (!_selectedSkills.contains(value) && 
                    !_availableSkills.contains(value)) {
                  _selectedSkills.add(value);
                }
              });
            }
          },
        ),
        const SizedBox(height: 24),
        const Text(
          'Selected Skills:',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.deepGray,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _selectedSkills.map((skill) {
            return Chip(
              label: Text(skill),
              deleteIcon: const Icon(Icons.close, size: 16),
              onDeleted: () {
                setState(() {
                  _selectedSkills.remove(skill);
                });
              },
              backgroundColor: AppColors.tealBlue.withOpacity(0.1),
              deleteIconColor: AppColors.coral,
            );
          }).toList(),
        ),
      ],
    );
  }
  
  Widget _buildCertificationsForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _certificationController,
                decoration: const InputDecoration(
                  labelText: 'Certification Name',
                  hintText: 'e.g., AWS Certified Developer',
                  prefixIcon: Icon(Icons.workspace_premium),
                ),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                if (_certificationController.text.isNotEmpty) {
                  setState(() {
                    _certifications.add(_certificationController.text);
                    _certificationController.clear();
                  });
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Your Certifications:',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.deepGray,
          ),
        ),
        const SizedBox(height: 8),
        if (_certifications.isEmpty)
          const Text(
            'No certifications added yet',
            style: TextStyle(
              fontStyle: FontStyle.italic,
              color: Colors.grey,
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _certifications.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: const Icon(
                  Icons.verified,
                  color: AppColors.tealBlue,
                ),
                title: Text(_certifications[index]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: AppColors.coral),
                  onPressed: () {
                    setState(() {
                      _certifications.removeAt(index);
                    });
                  },
                ),
              );
            },
          ),
      ],
    );
  }
}
