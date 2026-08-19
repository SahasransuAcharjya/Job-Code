import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../utils/responsive.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  bool _jobAlerts = true;
  bool _messageAlerts = true;
  bool _applicationUpdates = true;
  bool _saveResumeLocally = true;
  bool _darkMode = false;
  String _selectedLanguage = 'English';
  String _selectedFontSize = 'Medium';

  final List<String> _languages = ['English', 'Spanish', 'French', 'German', 'Chinese', 'Japanese', 'Hindi'];
  final List<String> _fontSizes = ['Small', 'Medium', 'Large'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ResponsiveLayout(
        mobile: _buildMobileLayout(),
        tablet: _buildTabletLayout(),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAccountSection(),
          const SizedBox(height: 24),
          _buildNotificationsSection(),
          const SizedBox(height: 24),
          _buildPrivacySection(),
          const SizedBox(height: 24),
          _buildAppearanceSection(),
          const SizedBox(height: 24),
          _buildHelpSection(),
          const SizedBox(height: 24),
          _buildLogoutButton(),
          const SizedBox(height: 50),
          const Center(
            child: Text(
              'HiredUp v1.0.0',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 250,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
              ),
              const SizedBox(height: 16),
              const Text(
                'John Smith',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGray,
                ),
              ),
              const Text(
                'john.smith@example.com',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),
              _buildSettingNavItem('Account', Icons.person, 0),
              _buildSettingNavItem('Notifications', Icons.notifications, 1),
              _buildSettingNavItem('Privacy', Icons.lock, 2),
              _buildSettingNavItem('Appearance', Icons.color_lens, 3),
              _buildSettingNavItem('Help & Support', Icons.help, 4),
              const Spacer(),
              _buildLogoutButton(),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'HiredUp v1.0.0',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAccountSection(),
                const SizedBox(height: 24),
                _buildNotificationsSection(),
                const SizedBox(height: 24),
                _buildPrivacySection(),
                const SizedBox(height: 24),
                _buildAppearanceSection(),
                const SizedBox(height: 24),
                _buildHelpSection(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingNavItem(String title, IconData icon, int index) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        // Navigate to section
      },
    );
  }

  Widget _buildAccountSection() {
    return _buildSection(
      title: 'Account Settings',
      icon: Icons.person,
      children: [
        ListTile(
          title: const Text('Edit Profile'),
          subtitle: const Text('Update your personal information'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to edit profile
          },
        ),
        ListTile(
          title: const Text('Change Password'),
          subtitle: const Text('Update your password'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to change password
          },
        ),
        ListTile(
          title: const Text('Email'),
          subtitle: const Text('john.smith@example.com'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Change email
          },
        ),
        ListTile(
          title: const Text('Phone Number'),
          subtitle: const Text('(555) 123-4567'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Change phone number
          },
        ),
        ListTile(
          title: const Text('Linked Accounts'),
          subtitle: const Text('Google, LinkedIn'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Manage linked accounts
          },
        ),
      ],
    );
  }

  Widget _buildNotificationsSection() {
    return _buildSection(
      title: 'Notifications',
      icon: Icons.notifications,
      children: [
        SwitchListTile(
          title: const Text('Email Notifications'),
          subtitle: const Text('Receive notifications via email'),
          value: _emailNotifications,
          activeColor: AppColors.tealBlue,
          onChanged: (value) {
            setState(() {
              _emailNotifications = value;
            });
          },
        ),
        SwitchListTile(
          title: const Text('Push Notifications'),
          subtitle: const Text('Receive notifications on your device'),
          value: _pushNotifications,
          activeColor: AppColors.tealBlue,
          onChanged: (value) {
            setState(() {
              _pushNotifications = value;
            });
          },
        ),
        const Divider(),
        SwitchListTile(
          title: const Text('Job Alerts'),
          subtitle: const Text('Get notified about new job matches'),
          value: _jobAlerts,
          activeColor: AppColors.tealBlue,
          onChanged: (value) {
            setState(() {
              _jobAlerts = value;
            });
          },
        ),
        SwitchListTile(
          title: const Text('Message Alerts'),
          subtitle: const Text('Get notified about new messages'),
          value: _messageAlerts,
          activeColor: AppColors.tealBlue,
          onChanged: (value) {
            setState(() {
              _messageAlerts = value;
            });
          },
        ),
        SwitchListTile(
          title: const Text('Application Updates'),
          subtitle: const Text('Get notified about application status changes'),
          value: _applicationUpdates,
          activeColor: AppColors.tealBlue,
          onChanged: (value) {
            setState(() {
              _applicationUpdates = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildPrivacySection() {
    return _buildSection(
      title: 'Privacy & Data',
      icon: Icons.lock,
      children: [
        ListTile(
          title: const Text('Privacy Settings'),
          subtitle: const Text('Manage who can see your profile'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to privacy settings
          },
        ),
        ListTile(
          title: const Text('Data Usage'),
          subtitle: const Text('Manage how your data is used'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to data usage
          },
        ),
        SwitchListTile(
          title: const Text('Save Resume Locally'),
          subtitle: const Text('Store your resume on this device'),
          value: _saveResumeLocally,
          activeColor: AppColors.tealBlue,
          onChanged: (value) {
            setState(() {
              _saveResumeLocally = value;
            });
          },
        ),
        ListTile(
          title: const Text('Download My Data'),
          subtitle: const Text('Get a copy of your personal data'),
          trailing: const Icon(Icons.download),
          onTap: () {
            // Download data
          },
        ),
        ListTile(
          title: const Text('Delete Account'),
          subtitle: const Text('Permanently delete your account and data'),
          trailing: const Icon(Icons.delete, color: AppColors.coral),
          onTap: () {
            _showDeleteAccountDialog();
          },
        ),
      ],
    );
  }

  Widget _buildAppearanceSection() {
    return _buildSection(
      title: 'Appearance',
      icon: Icons.color_lens,
      children: [
        SwitchListTile(
          title: const Text('Dark Mode'),
          subtitle: const Text('Switch between light and dark themes'),
          value: _darkMode,
          activeColor: AppColors.tealBlue,
          onChanged: (value) {
            setState(() {
              _darkMode = value;
            });
          },
        ),
        ListTile(
          title: const Text('Language'),
          subtitle: Text(_selectedLanguage),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            _showLanguageSelector();
          },
        ),
        ListTile(
          title: const Text('Font Size'),
          subtitle: Text(_selectedFontSize),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            _showFontSizeSelector();
          },
        ),
      ],
    );
  }

  Widget _buildHelpSection() {
    return _buildSection(
      title: 'Help & Support',
      icon: Icons.help,
      children: [
        ListTile(
          title: const Text('FAQ'),
          subtitle: const Text('Frequently asked questions'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to FAQ
          },
        ),
        ListTile(
          title: const Text('Contact Support'),
          subtitle: const Text('Get help from our team'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to contact support
          },
        ),
        ListTile(
          title: const Text('Report a Bug'),
          subtitle: const Text('Help us improve the app'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to report a bug
          },
        ),
        ListTile(
          title: const Text('Terms of Service'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to terms of service
          },
        ),
        ListTile(
          title: const Text('Privacy Policy'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to privacy policy
          },
        ),
        ListTile(
          title: const Text('About'),
          subtitle: const Text('Learn more about HiredUp'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to about
          },
        ),
      ],
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        },
        icon: const Icon(Icons.logout),
        label: const Text('Log Out'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.coral,
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.tealBlue),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.deepGray,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone, and all your data will be permanently lost.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Account deletion is disabled in this demo'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.coral,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showLanguageSelector() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Select Language',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _languages.length,
                itemBuilder: (context, index) {
                  final language = _languages[index];
                  return RadioListTile<String>(
                    title: Text(language),
                    value: language,
                    groupValue: _selectedLanguage,
                    onChanged: (value) {
                      setState(() {
                        _selectedLanguage = value!;
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  void _showFontSizeSelector() {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Select Font Size'),
        children: _fontSizes.map((size) {
          return SimpleDialogOption(
            onPressed: () {
              setState(() {
                _selectedFontSize = size;
              });
              Navigator.pop(context);
            },
            child: Text(
              size,
              style: TextStyle(
                fontSize: size == 'Small' ? 14 : size == 'Medium' ? 16 : 18,
                fontWeight: _selectedFontSize == size ? FontWeight.bold : FontWeight.normal,
                color: _selectedFontSize == size ? AppColors.tealBlue : AppColors.deepGray,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
