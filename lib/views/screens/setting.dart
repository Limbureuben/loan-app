import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/userService.dart';
import '../landing/home_screen.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  static const Color primaryColor = Color(0xFF34BB78);
  static const Color backgroundColor = Colors.white;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _darkMode = false;
  String _selectedLanguage = 'English';
  String _selectedCalendar = 'Gregorian';
  final List<String> _languages = ['English'];
  final List<String> _calendars = ['Gregorian'];
  // final String token;

  // SettingsPage({required this.token});

  String _username = 'Loading...';
  String _phoneNumber = 'Loading...'; // Changed from email to phoneNumber
  bool _profileLoading = true;
  final ProfileService _profileService = ProfileService();

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _loadProfileData();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _darkMode = prefs.getBool('darkMode') ?? false;
      _selectedLanguage = prefs.getString('language') ?? 'English';
      _selectedCalendar = prefs.getString('calendar') ?? 'Gregorian';
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', _darkMode);
    await prefs.setString('language', _selectedLanguage);
    await prefs.setString('calendar', _selectedCalendar);
  }


  Future<void> _loadProfileData() async {
  try {
    final profileData = await _profileService.fetchProfile();
    setState(() {
      _username = profileData['username'] ?? 'User Name';
      _phoneNumber = profileData['phone'] ?? 'No phone number'; // Adjust field name based on your API
      _profileLoading = false;
    });
  } catch (e) {
    setState(() {
      _username = 'User Name';
      _phoneNumber = 'No phone number';
      _profileLoading = false;
    });
    print('Error loading profile: $e');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to load profile data'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}


Future<String?> getAccessToken() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('access_token');
}

void _showLanguageDialog() {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: SettingsPage.backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Animate(
        effects: const [FadeEffect(), ScaleEffect()],
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: SettingsPage.primaryColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: Center(
                child: Text(
                  'Select Language',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 250,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: _languages.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(
                    _languages[index],
                    style: GoogleFonts.poppins(),
                  ),
                  trailing: _selectedLanguage == _languages[index]
                      ? Icon(Icons.check, color: SettingsPage.primaryColor)
                      : null,
                  onTap: () {
                    setState(() => _selectedLanguage = _languages[index]);
                    _saveSettings();
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}


  void _showCalendarDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: SettingsPage.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20)),
        child: Animate(
          effects: const [FadeEffect(), ScaleEffect()],
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: SettingsPage.primaryColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20)),
                ),
                child: Center(
                  child: Text('Select Calendar',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 18,
                    )),
                ),
              ),
              SizedBox(
                height: 250,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: _calendars.length,
                  itemBuilder: (context, index) => ListTile(
                    title: Text(_calendars[index],
                      style: GoogleFonts.poppins()),
                    trailing: _selectedCalendar == _calendars[index]
                      ? Icon(Icons.check, color: SettingsPage.primaryColor)
                      : null,
                    onTap: () {
                      setState(() => _selectedCalendar = _calendars[index]);
                      _saveSettings();
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: SettingsPage.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20)),
        child: Animate(
          effects: [
            FadeEffect(duration: 300.ms),
            ScaleEffect(
              duration: 300.ms,
              curve: Curves.easeOutBack,
              begin: const Offset(0.8, 0.8),
            ),
          ],
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade700,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20)),
                ),
                child: Center(
                  child: Text('Logout', 
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 18,
                    )),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Are you sure you want to logout?',
                  style: GoogleFonts.poppins()),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.grey.shade600,
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Text('Cancel',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500)),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade700,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () async {
                        // Haptic feedback
                        
                        // Show loading dialog
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) => const Center(
                            child: CircularProgressIndicator(
                              color: SettingsPage.primaryColor,
                            ),
                          ),
                        );
                        
                        try {
                          // Clear all stored authentication data
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.remove('access_token');
                          await prefs.remove('refresh_token');
                          await prefs.remove('username');
                          await prefs.remove('userId');
                          
                          // Close loading dialog
                          Navigator.pop(context);
                          
                          // Show success snackbar
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Logged out successfully',
                                style: GoogleFonts.poppins(),
                              ),
                              backgroundColor: SettingsPage.primaryColor,
                              duration: const Duration(seconds: 2),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                          
                          // Navigate to login screen after a small delay
                          Future.delayed(const Duration(milliseconds: 1500), () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeScreen(),
                              ),
                              (route) => false,
                            );
                          });
                          
                        } catch (e) {
                          // Close loading dialog if error occurs
                          Navigator.pop(context);
                          
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Logout failed: ${e.toString()}',
                                style: GoogleFonts.poppins(),
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      child: Text('Logout',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        )),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


void _showDeleteAccountDialog() {
  showDialog(
    context: context,
    builder: (dialogContext) => Dialog(
      backgroundColor: SettingsPage.backgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Animate(
        effects: const [FadeEffect(), ScaleEffect()],
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Dialog Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.shade700,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Center(
                child: Text(
                  'Delete Account',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            // Warning text
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'This action cannot be undone. All your data will be permanently deleted.',
                style: GoogleFonts.poppins(),
              ),
            ),

            // Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey.shade600,
                    ),
                    onPressed: () => Navigator.pop(dialogContext), // Use dialog context here
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () async {
                      Navigator.pop(dialogContext); // Close the confirmation dialog

                      // Show loading while deleting
                      showDialog(
                        context: context, // outer context is fine here
                        barrierDismissible: false,
                        builder: (_) => const Center(child: CircularProgressIndicator()),
                      );

                      try {
                        final profileService = ProfileService();
                        await profileService.deleteAccount();

                        // Close loading indicator if still mounted
                        if (!mounted) return;
                        Navigator.pop(context);

                        // Clear prefs and navigate after deletion
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.clear();

                        if (!mounted) return;
                        Navigator.popUntil(context, (route) => route.isFirst);
                        Navigator.pushReplacementNamed(context, '/login');
                      } catch (e) {
                        if (!mounted) return;
                        Navigator.pop(context); // Close loading indicator
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Error: $e")),
                        );
                      }
                    },
                    child: Text(
                      'Delete',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Settings', 
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          )),
        centerTitle: true,
        elevation: 0,
        backgroundColor: SettingsPage.backgroundColor,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Animate(
              effects: const [FadeEffect(), SlideEffect()],
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: SettingsPage.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: SettingsPage.primaryColor.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: SettingsPage.primaryColor.withOpacity(0.2),
                        border: Border.all(
                          color: SettingsPage.primaryColor,
                          width: 2,
                        ),
                      ),
                      child: _profileLoading
                          ? CircularProgressIndicator(
                              color: SettingsPage.primaryColor,
                              strokeWidth: 2,
                            )
                          : Icon(Icons.person,
                              size: 30,
                              color: SettingsPage.primaryColor),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_username,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            )),
                          Text(_phoneNumber,
                            style: GoogleFonts.poppins(
                              color: Colors.grey.shade600,
                            )),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        // Add edit functionality here if needed
                      },
                      icon: Icon(Icons.edit,
                        color: SettingsPage.primaryColor),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // App Settings Section
            Animate(
              effects: const [FadeEffect(), SlideEffect()],
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('APP SETTINGS', 
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade600,
                          fontSize: 12,
                          letterSpacing: 1,
                        )),
                      const SizedBox(height: 16),
                      // Dark Mode Switch
                      _buildSettingItem(
                        icon: Icons.dark_mode,
                        title: 'Dark Mode',
                        trailing: Switch(
                          value: _darkMode,
                          onChanged: (value) {
                            setState(() => _darkMode = value);
                            _saveSettings();
                          },
                          activeColor: SettingsPage.primaryColor,
                        ),
                      ),
                      const Divider(height: 1),
                      // Language Selection
                      _buildSettingItem(
                        icon: Icons.language,
                        title: 'Language',
                        subtitle: _selectedLanguage,
                        onTap: _showLanguageDialog,
                      ),
                      const Divider(height: 1),
                      // Calendar Selection
                      _buildSettingItem(
                        icon: Icons.calendar_today,
                        title: 'Calendar',
                        subtitle: _selectedCalendar,
                        onTap: _showCalendarDialog,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Account Section
            Animate(
              effects: const [FadeEffect(), SlideEffect()],
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ACCOUNT', 
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade600,
                          fontSize: 12,
                          letterSpacing: 1,
                        )),
                      const SizedBox(height: 16),
                      // Logout Button
                      _buildSettingItem(
                        icon: Icons.logout,
                        title: 'Logout',
                        iconColor: Colors.orange.shade700,
                        textColor: Colors.orange.shade700,
                        onTap: _showLogoutDialog,
                      ),
                      const Divider(height: 1),
                      // Delete Account Button
                      _buildSettingItem(
                        icon: Icons.delete_forever,
                        title: 'Delete Account',
                        iconColor: Colors.red.shade700,
                        textColor: Colors.red.shade700,
                        onTap: _showDeleteAccountDialog,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // App Version
            Animate(
              effects: const [FadeEffect(), ScaleEffect()],
              child: Text('App Version 1.0.0', 
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade500,
                  fontSize: 12,
                )),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    String? subtitle,
    Color? iconColor,
    Color? textColor,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: (iconColor ?? SettingsPage.primaryColor).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon,
          color: iconColor ?? SettingsPage.primaryColor,
          size: 20,
        ),
      ),
      title: Text(title,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          color: textColor ?? Colors.black87,
        )),
      subtitle: subtitle != null ? Text(subtitle,
        style: GoogleFonts.poppins(
          color: Colors.grey.shade600,
          fontSize: 12,
        )) : null,
      trailing: trailing ?? const Icon(Icons.chevron_right,
        color: Colors.grey),
      onTap: onTap,
    );
  }
}