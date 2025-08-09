// import 'package:flutter/material.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:quickalert/quickalert.dart';
// import '../../services/authService.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> with TickerProviderStateMixin {
//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   final _formKey = GlobalKey<FormState>();

//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _idNumberController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController = TextEditingController();
//   String? phoneNumber;

//   bool _isLoading = false;
//   String? _error;

//   final Color mainGreen = const Color(0xFF06923E);
//   final Color milkBackground = const Color.fromARGB(255, 250, 250, 250); // soft milk tone

//   @override
//   void initState() {
//     super.initState();

//     _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
//     _slideController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));

//     _fadeAnimation = CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);
//     _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

//     _fadeController.forward();
//     _slideController.forward();
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     _slideController.dispose();
//     _fullNameController.dispose();
//     _idNumberController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;

//     if (phoneNumber == null || phoneNumber!.isEmpty) {
//       QuickAlert.show(
//         context: context,
//         type: QuickAlertType.warning,
//         title: 'Missing Phone Number',
//         text: 'Please enter your phone number.',
//       );
//       return;
//     }

//     if (_passwordController.text != _confirmPasswordController.text) {
//       QuickAlert.show(
//         context: context,
//         type: QuickAlertType.warning,
//         title: 'Password Mismatch',
//         text: 'Passwords do not match.',
//       );
//       return;
//     }

//     setState(() => _isLoading = true);

//     final result = await AuthService.registerUser(
//       fullName: _fullNameController.text.trim(),
//       phone: phoneNumber!,
//       idNumber: _idNumberController.text.trim(),
//       password: _passwordController.text.trim(),
//       confirmPassword: _confirmPasswordController.text.trim(),
//     );

//     setState(() => _isLoading = false);

//     if (result['success']) {
//       QuickAlert.show(
//         context: context,
//         type: QuickAlertType.success,
//         text: 'Registration successful!',
//         confirmBtnText: 'Okay',
//         confirmBtnColor: Colors.green,
//         borderRadius: 4.0,
//       ).then((_) => Navigator.pushReplacementNamed(context, '/login'));
//     } else {
//       QuickAlert.show(
//         context: context,
//         type: QuickAlertType.error,
//         text: result['message'],
//         confirmBtnText: 'Okay',
//         confirmBtnColor: Colors.red,
//         borderRadius: 4.0,
//       );
//     }
//   }

//   Widget _buildInputField(String hint,
//       {bool isPassword = false, required TextEditingController controller, String? Function(String?)? validator}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20),
//       child: TextFormField(
//         controller: controller,
//         obscureText: isPassword,
//         validator: validator ?? (value) => (value == null || value.isEmpty) ? 'Required' : null,
//         decoration: InputDecoration(
//           hintText: hint,
//           filled: true,
//           fillColor: Colors.white,
//           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: milkBackground,
//       body: Stack(
//         children: [
//           Opacity(
//             opacity: 0.05,
//             child: Image.asset(
//               'assets/images/illution.png',
//               height: double.infinity,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),

//           SafeArea(
//             child: FadeTransition(
//               opacity: _fadeAnimation,
//               child: SlideTransition(
//                 position: _slideAnimation,
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24),
//                   child: ListView(
//                     children: [
//                       const SizedBox(height: 30),
//                       const Text(
//                         "Register",
//                         style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
//                       ),
//                       const SizedBox(height: 30),

//                       if (_error != null)
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 10),
//                           child: Text(_error!, style: const TextStyle(color: Colors.red)),
//                         ),

//                       Form(
//                         key: _formKey,
//                         child: Column(
//                           children: [
//                             _buildInputField(
//                               'Enter your full name',
//                               controller: _fullNameController,
//                             ),
//                             const SizedBox(height: 5),
//                             IntlPhoneField(
//                               decoration: const InputDecoration(
//                                 labelText: 'Phone Number',
//                                 border: OutlineInputBorder(),
//                               ),
//                               initialCountryCode: 'TZ',
//                               onChanged: (phone) {
//                                 phoneNumber = phone.completeNumber;
//                               },
//                             ),
//                             _buildInputField(
//                               'Enter your National ID (20 digits)',
//                               controller: _idNumberController,
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) return 'Please enter your ID';
//                                 if (value.length != 20 || !RegExp(r'^\d{20}$').hasMatch(value)) {
//                                   return 'ID must be exactly 20 digits';
//                                 }
//                                 return null;
//                               },
//                             ),
//                             _buildInputField(
//                               'Enter your password',
//                               isPassword: true,
//                               controller: _passwordController,
//                               validator: (value) => (value == null || value.length < 6)
//                                   ? 'Minimum 6 characters required'
//                                   : null,
//                             ),
//                             _buildInputField(
//                               'Confirm your password',
//                               isPassword: true,
//                               controller: _confirmPasswordController,
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) return 'Confirm your password';
//                                 if (value != _passwordController.text) return 'Passwords do not match';
//                                 return null;
//                               },
//                             ),
//                             _isLoading
//                                 ? const CircularProgressIndicator()
//                                 : ElevatedButton(
//                                     onPressed: _submit,
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: mainGreen,
//                                       minimumSize: const Size.fromHeight(50),
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                     ),
//                                     child: const Text(
//                                       'Register',
//                                       style: TextStyle(fontSize: 16, color: Colors.white),
//                                     ),
//                                   ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 20),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Text("Already have an account? "),
//                           GestureDetector(
//                             onTap: () => Navigator.pushNamed(context, '/login'),
//                             child: Text(
//                               "Login",
//                               style: TextStyle(
//                                 color: mainGreen,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:quickalert/quickalert.dart';
import '../../services/authService.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _idNumberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  String? phoneNumber;

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  // String? _error;

  static const Color mainColor = Color(0xFF34BB78);
  static const Color lightGreen = Color(0xFFE8F5E8);

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _slideController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));

    _fadeAnimation = CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _fullNameController.dispose();
    _idNumberController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (phoneNumber == null || phoneNumber!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Please enter your phone number.',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.orange, // Warning color
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      // QuickAlert.show(
      //   context: context,
      //   type: QuickAlertType.warning,
      //   title: 'Password Mismatch',
      //   text: 'Passwords do not match.',
      // );

      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Passwords do not match.',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.orange, // Warning color
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );

      return;
    }

    setState(() => _isLoading = true);

    final result = await AuthService.registerUser(
      fullName: _fullNameController.text.trim(),
      phone: phoneNumber!,
      idNumber: _idNumberController.text.trim(),
      password: _passwordController.text.trim(),
      confirmPassword: _confirmPasswordController.text.trim(),
    );

    setState(() => _isLoading = false);

    // if (result['success']) {
    //   QuickAlert.show(
    //     context: context,
    //     type: QuickAlertType.success,
    //     text: 'Registration successful!',
    //     confirmBtnText: 'Continue',
    //     confirmBtnColor: mainColor,
    //     borderRadius: 12.0,
    //   ).then((_) => Navigator.pushReplacementNamed(context, '/login'));
    // } else {
    //   QuickAlert.show(
    //     context: context,
    //     type: QuickAlertType.error,
    //     text: result['message'],
    //     confirmBtnText: 'Try Again',
    //     confirmBtnColor: Colors.red,
    //     borderRadius: 12.0,
    //   );
    // }

      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Registration successful!',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: mainColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            duration: const Duration(seconds: 2),
          ),
        );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result['message'],
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  }

  Widget _buildInputField(
  String hint,
  TextEditingController controller, {
  bool isPassword = false,
  bool obscureText = false,
  VoidCallback? toggleVisibility,
  String? Function(String?)? validator,
  IconData? prefixIcon,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextFormField(
        controller: controller,
        obscureText: obscureText,
        validator: validator ?? (value) => (value == null || value.isEmpty) ? 'This field is required' : null,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400]),
          filled: true,
          fillColor: const Color(0xFFF8F9FA),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.grey[200]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.grey[200]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: mainColor, width: 2),
          ),
          prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey[400]) : null,
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: Colors.grey[400],
                  ),
                  onPressed: toggleVisibility,
                )
              : null,
        ),
      ),
      const SizedBox(height: 20),
    ],
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar with Back Arrow
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios, color: mainColor, size: 24),
                    splashRadius: 20,
                  ),
                  const Expanded(
                    child: Text(
                      'Create Account',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48), // Balance the back button
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),

                        // Decorative Header with Graphics
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                mainColor.withOpacity(0.1),
                                lightGreen.withOpacity(0.3),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              // Main Icon/Logo placeholder
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: mainColor,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: mainColor.withOpacity(0.3),
                                      blurRadius: 15,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.person_add,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'Join Us',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Create your account to get started with our services',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),
                        // Registration Form
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 20,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildInputField(
                                  'Enter your full name',
                                  _fullNameController,
                                  prefixIcon: Icons.person_outline,
                                ),
                                const SizedBox(height: 8),
                                IntlPhoneField(
                                  decoration: InputDecoration(
                                    hintText: 'Enter your phone number',
                                    hintStyle: TextStyle(color: Colors.grey[400]),
                                    filled: true,
                                    fillColor: const Color(0xFFF8F9FA),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide(color: Colors.grey[200]!),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide(color: Colors.grey[200]!),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: const BorderSide(color: mainColor, width: 2),
                                    ),
                                  ),
                                  initialCountryCode: 'TZ',
                                  onChanged: (phone) {
                                    phoneNumber = phone.completeNumber;
                                  },
                                ),
                                const SizedBox(height: 20),
                                _buildInputField(
                                  'Enter your National ID (20 digits)',
                                  _idNumberController,
                                  prefixIcon: Icons.credit_card,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) return 'Please enter your ID';
                                    if (value.length != 20 || !RegExp(r'^\d{20}$').hasMatch(value)) {
                                      return 'ID must be exactly 20 digits';
                                    }
                                    return null;
                                  },
                                ),

                                _buildInputField(
                                  'Enter your password (min. 6 characters)',
                                  _passwordController,
                                  isPassword: true,
                                  obscureText: _obscurePassword,
                                  prefixIcon: Icons.lock_outline,
                                  toggleVisibility: () {
                                    setState(() => _obscurePassword = !_obscurePassword);
                                  },
                                  validator: (value) => (value == null || value.length < 6)
                                      ? 'Password must be at least 6 characters'
                                      : null,
                                ),

                                _buildInputField(
                                  'Confirm your password',
                                  _confirmPasswordController,
                                  isPassword: true,
                                  obscureText: _obscureConfirmPassword,
                                  prefixIcon: Icons.lock_outline,
                                  toggleVisibility: () {
                                    setState(() => _obscureConfirmPassword = !_obscureConfirmPassword);
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) return 'Please confirm your password';
                                    if (value != _passwordController.text) return 'Passwords do not match';
                                    return null;
                                  },
                                ),

                                const SizedBox(height: 12),

                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: _isLoading ? null : _submit,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: mainColor,
                                      foregroundColor: Colors.white,
                                      minimumSize: const Size.fromHeight(54),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      elevation: 0,
                                      shadowColor: mainColor.withOpacity(0.3),
                                    ),
                                    child: _isLoading
                                        ? const SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Text(
                                            'Create Account',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Login Link
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey[200]!),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Already have an account? ",
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => Navigator.pushNamed(context, '/login'),
                                child: const Text(
                                  "Sign In",
                                  style: TextStyle(
                                    color: mainColor,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Decorative Bottom Elements
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: mainColor.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 20,
                              height: 8,
                              decoration: BoxDecoration(
                                color: mainColor,
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: mainColor.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}