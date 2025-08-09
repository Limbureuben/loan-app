import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../landing/home_screen.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  static const Color primaryColor = Color(0xFF34BB78); 

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _darkMode = false;
  String _selectedLanguage = 'English';
  String _selectedCalendar = 'Gregorian';
  final List<String> _languages = ['English', 'Spanish', 'French', 'German'];
  final List<String> _calendars = ['Gregorian', 'Hijri', 'Hebrew', 'Chinese'];

  @override
  void initState() {
    super.initState();
    _loadSettings();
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

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => Animate(
        effects: const [FadeEffect(), ScaleEffect()],
        child: AlertDialog(
          title: Text('Select Language', 
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _languages.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(_languages[index]),
                onTap: () {
                  setState(() => _selectedLanguage = _languages[index]);
                  _saveSettings();
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showCalendarDialog() {
    showDialog(
      context: context,
      builder: (context) => Animate(
        effects: const [FadeEffect(), ScaleEffect()],
        child: AlertDialog(
          title: Text('Select Calendar',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _calendars.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(_calendars[index]),
                onTap: () {
                  setState(() => _selectedCalendar = _calendars[index]);
                  _saveSettings();
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  // void _showLogoutDialog() {
  //   showDialog(
  //     context: context,
  //     builder: (context) => Animate(
  //       effects: const [FadeEffect(), SlideEffect(begin: Offset(0, -0.1))],
  //       child: AlertDialog(
  //         title: Text('Logout', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
  //         content: const Text('Are you sure you want to logout?'),
  //         actions: [
  //           TextButton(
  //             onPressed: () => Navigator.pop(context),
  //             child: const Text('Cancel'),
  //           ),
  //           TextButton(
  //             onPressed: () {
  //               // Implement logout logic
  //               Navigator.popUntil(context, (route) => route.isFirst);
  //             },
  //             child: const Text('Logout', style: TextStyle(color: Colors.red)),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }


  void _showLogoutDialog() {
  showDialog(
    context: context,
    builder: (context) => Animate(
      effects: [
        FadeEffect(duration: 300.ms),
        ScaleEffect(
          duration: 300.ms,
          curve: Curves.easeOutBack,
          begin: const Offset(0.8, 0.8),
        ),
      ],
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text('Logout', 
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.red[700],
          ),
        ),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              // Haptic feedback
              
              // Show loading dialog
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const Center(
                  child: CircularProgressIndicator(),
                ),
              );
              
              try {
                // Clear all stored authentication data
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('access_token');
                await prefs.remove('refresh_token');
                await prefs.remove('username');
                await prefs.remove('userId');
                
                // Optional: Clear all preferences if needed
                // await prefs.clear();
                
                // Close loading dialog
                Navigator.pop(context);
                
                // Show success snackbar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Logged out successfully',
                      style: GoogleFonts.poppins(),
                    ),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    action: SnackBarAction(
                      label: 'OK',
                      textColor: Colors.white,
                      onPressed: () {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      },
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
                    (route) => false, // Remove all routes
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
            child: const Text('Logout', 
              style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    ),
  );
}

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => Animate(
        effects: const [FadeEffect(), ScaleEffect()],
        child: AlertDialog(
          title: Text('Delete Account', 
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.red)),
          content: const Text('This action cannot be undone. All your data will be permanently deleted.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                // Implement account deletion logic
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', 
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // App Settings Section
            Animate(
              effects: const [FadeEffect(), SlideEffect(begin: Offset(-0.5, 0))],
              child: Card(
                elevation: 4,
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
                        )),
                      const SizedBox(height: 16),
                      // Dark Mode Switch
                      ListTile(
                        leading: Icon(Icons.dark_mode, 
                          color: SettingsPage.primaryColor),
                        title: Text('Dark Mode', 
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                        trailing: Switch(
                          value: _darkMode,
                          onChanged: (value) {
                            setState(() => _darkMode = value);
                            _saveSettings();
                          },
                          activeColor: SettingsPage.primaryColor,
                        ),
                      ),
                      // Language Selection
                      ListTile(
                        leading: Icon(Icons.language, 
                          color: SettingsPage.primaryColor),
                        title: Text('Language', 
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                        subtitle: Text(_selectedLanguage),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: _showLanguageDialog,
                      ),
                      // Calendar Selection
                      ListTile(
                        leading: Icon(Icons.calendar_today, 
                          color: SettingsPage.primaryColor),
                        title: Text('Calendar', 
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                        subtitle: Text(_selectedCalendar),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: _showCalendarDialog,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Account Section
            Animate(
              effects: const [FadeEffect(), SlideEffect(begin: Offset(0.5, 0))],
              child: Card(
                elevation: 4,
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
                        )),
                      const SizedBox(height: 16),
                      // Logout Button
                      ListTile(
                        leading: Icon(Icons.logout,
                          color: Colors.orange.shade700),
                        title: Text('Logout',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            color: Colors.orange.shade700,
                          )),
                        onTap: _showLogoutDialog,
                      ),
                      // Delete Account Button
                      ListTile(
                        leading: Icon(Icons.delete_forever, 
                          color: Colors.red.shade700),
                        title: Text('Delete Account', 
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            color: Colors.red.shade700,
                          )),
                        onTap: _showDeleteAccountDialog,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // App Version
            Animate(
              effects: const [FadeEffect(), ScaleEffect()],
              child: Padding(
                padding: const EdgeInsets.only(top: 30),
                child: Text('App Version 1.0.0', 
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}