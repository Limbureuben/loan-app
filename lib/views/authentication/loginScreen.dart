import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:samia_app/services/authService.dart';
import './registerScreen.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:quickalert/quickalert.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  PhoneNumber? phoneNumber;
  final TextEditingController _passwordController = TextEditingController();
  bool loading = false;
  String message = '';
  bool _obscurePassword = true;

  static const Color mainColor = Color(0xFF34BB78);
  static const Color lightGreen = Color(0xFFE8F5E8);

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void _navigateToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
    ).then((_) {
      // Optional: Add any post-navigation logic here
    });
  }

  Future<void> _submitLogin() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();
    final fullPhone = phoneNumber?.completeNumber;

    if (fullPhone == null || fullPhone.isEmpty) {
      // QuickAlert.show(
      //   context: context,
      //   type: QuickAlertType.error,
      //   text: "Please enter your phone number",
      //   confirmBtnText: 'OK',
      // );

      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          "Please enter your phone number",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red, // Error color
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );

      return;
    }

    setState(() {
      loading = true;
      message = '';
    });

    final result = await AuthService.loginUser(
      phone: fullPhone,
      password: _passwordController.text.trim(),
    );

    setState(() {
      loading = false;
    });

    // if (result['success']) {
    //   QuickAlert.show(
    //     context: context,
    //     type: QuickAlertType.success,
    //     text: 'Login successful!',
    //     confirmBtnText: 'Continue',
    //     confirmBtnColor: mainColor,
    //     onConfirmBtnTap: () {
    //       Navigator.pop(context);
    //       Navigator.pushReplacementNamed(context, '/loan');
    //     },
    //   ).then((_) {
    //     // Add any post-success logic here
    //   });
    // } else {
    //   QuickAlert.show(
    //     context: context,
    //     type: QuickAlertType.error,
    //     text: result['message'] ?? "Login failed",
    //     confirmBtnText: 'Retry',
    //   );
    // }



    if (result['success']) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Login successful!',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: mainColor, // Your theme green
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 2),
        ),
      );

      // Navigate after short delay so user can see the message
      Future.delayed(const Duration(milliseconds: 500), () {
        Navigator.pushReplacementNamed(context, '/loan');
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result['message'] ?? "Login failed",
            style: const TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red, // Error color
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: Column(
          children: [
            // Animated App Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios, color: mainColor, size: 24),
                    splashRadius: 20,
                  ),
                  Expanded(
                    child: Text(
                      'Welcome Back',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.2),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            
            // Main Content with Animations
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    
                    // Animated Header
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
                          // Animated Logo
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
                              Icons.phone_android,
                              color: Colors.white,
                              size: 40,
                            ),
                          )
                              .animate()
                              .scale(delay: 300.ms, duration: 500.ms)
                              .shake(delay: 800.ms, hz: 2),
                          
                          const SizedBox(height: 20),
                          const Text(
                            'Sign In',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          )
                              .animate()
                              .fadeIn(delay: 400.ms)
                              .slideY(begin: 0.2),
                          
                          const SizedBox(height: 8),
                          Text(
                            'Enter your credentials to access your account',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                              height: 1.4,
                            ),
                          )
                              .animate()
                              .fadeIn(delay: 500.ms),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 200.ms)
                        .slideY(begin: -0.2),
                    
                    const SizedBox(height: 40),
                    
                    // Animated Form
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
                            const SizedBox(height: 8),
                            IntlPhoneField(
                              decoration: InputDecoration(
                                hintText: 'Enter your phone number',
                                hintStyle: TextStyle(color: Colors.grey[400]),
                                filled: true,
                                fillColor: const Color(0xFFF8F9FA),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 18),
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
                                  borderSide: const BorderSide(
                                    color: mainColor, width: 2),
                                ),
                                prefixIcon: Icon(Icons.phone, color: Colors.grey[400]),
                              ),
                              initialCountryCode: 'TZ',
                              onSaved: (phone) => phoneNumber = phone,
                            )
                                .animate()
                                .fadeIn(delay: 600.ms)
                                .slideX(begin: -0.1),
                            
                            const SizedBox(height: 20),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                hintText: 'Enter your password',
                                hintStyle: TextStyle(color: Colors.grey[400]),
                                filled: true,
                                fillColor: const Color(0xFFF8F9FA),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 18),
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
                                  borderSide: const BorderSide(
                                    color: mainColor, width: 2),
                                ),
                                prefixIcon: Icon(
                                  Icons.lock_outline, 
                                  color: Colors.grey[400]),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword 
                                        ? Icons.visibility_off_outlined 
                                        : Icons.visibility_outlined,
                                    color: Colors.grey[400],
                                  ),
                                  onPressed: () {
                                    setState(() => _obscurePassword = !_obscurePassword);
                                  },
                                ),
                              ),
                              validator: (value) => 
                                  (value == null || value.isEmpty) 
                                      ? 'Please enter your password' 
                                      : null,
                            )
                                .animate()
                                .fadeIn(delay: 700.ms)
                                .slideX(begin: 0.1),
                            
                            const SizedBox(height: 32),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: loading ? null : _submitLogin,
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
                                child: loading
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Text(
                                        'Sign In',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            )
                                .animate()
                                .fadeIn(delay: 800.ms)
                                .scale(delay: 900.ms),
                          ],
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 400.ms)
                        .slideY(begin: 0.3),
                    
                    const SizedBox(height: 32),
                    
                    // Animated Register Link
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
                            "Don't have an account? ",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: _navigateToRegister,
                            child: Text(
                              "Create Account",
                              style: TextStyle(
                                color: mainColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            )
                                // .animate(onComplete: (controller) => controller.repeat())
                                // .fadeIn(delay: 1000.ms)
                                // .then(delay: 2.seconds)
                                // .tint(color: mainColor.withOpacity(0.7))
                                // .then(delay: 500.ms)
                                // .tint(color: mainColor),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 1000.ms),
                    
                    const SizedBox(height: 40),
                    
                    // Animated Bottom Indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: mainColor.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        )
                            .animate(onComplete: (controller) => controller.repeat())
                            .scale(delay: 1100.ms, duration: 800.ms)
                            .then(delay: 400.ms),
                            
                        const SizedBox(width: 8),
                        Container(
                          width: 20,
                          height: 8,
                          decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        )
                            .animate(onComplete: (controller) => controller.repeat())
                            .scale(delay: 1200.ms, duration: 800.ms)
                            .then(delay: 400.ms),
                           
                        const SizedBox(width: 8),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: mainColor.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(16),
                          ),
                        )
                            .animate(onComplete: (controller) => controller.repeat())
                            .scale(delay: 1300.ms, duration: 800.ms)
                            .then(delay: 400.ms)
                            
                      ],
                    )
                        .animate()
                        .fadeIn(delay: 1100.ms),
                    
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}




















































// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:samia_app/services/authService.dart';
// import './registerScreen.dart';
// import 'package:intl_phone_field/phone_number.dart';
// import 'package:quickalert/quickalert.dart';

// class PhoneLoginScreen extends StatefulWidget {
//   const PhoneLoginScreen({super.key});

//   @override
//   State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
// }

// class _PhoneLoginScreenState extends State<PhoneLoginScreen> with SingleTickerProviderStateMixin {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   PhoneNumber? phoneNumber;
//   final TextEditingController _passwordController = TextEditingController();
//   bool loading = false;
//   String message = '';
//   bool _obscurePassword = true;

//   late AnimationController _fadeController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   static const Color mainColor = Color(0xFF06923E);
//   static const Color lightGreen = Color(0xFFE8F5E8);

//   @override
//   void initState() {
//     super.initState();
//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1000),
//     );
//     _fadeAnimation = CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.3),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOutCubic));
//     _fadeController.forward();
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   void _navigateToRegister() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (_) => const RegisterScreen()),
//     );
//   }

//   Future<void> _submitLogin() async {
//     if (!_formKey.currentState!.validate()) return;

//     _formKey.currentState!.save();
//     final fullPhone = phoneNumber?.completeNumber;

//     if (fullPhone == null || fullPhone.isEmpty) {
//       QuickAlert.show(
//         context: context,
//         type: QuickAlertType.error,
//         text: "Please enter your phone number",
//         confirmBtnText: 'OK',
//       );
//       return;
//     }

//     setState(() {
//       loading = true;
//       message = '';
//     });

//     final result = await AuthService.loginUser(
//       phone: fullPhone,
//       password: _passwordController.text.trim(),
//     );

//     setState(() {
//       loading = false;
//     });

//     if (result['success']) {
//       QuickAlert.show(
//         context: context,
//         type: QuickAlertType.success,
//         text: 'Login successful!',
//         confirmBtnText: 'Continue',
//         confirmBtnColor: mainColor,
//         onConfirmBtnTap: () {
//           Navigator.pop(context);
//           Navigator.pushReplacementNamed(context, '/loan');
//         },
//       );
//     } else {
//       QuickAlert.show(
//         context: context,
//         type: QuickAlertType.error,
//         text: result['message'] ?? "Login failed",
//         confirmBtnText: 'Retry',
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF9F9F9),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Custom App Bar with Back Arrow
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               child: Row(
//                 children: [
//                   IconButton(
//                     onPressed: () => Navigator.pop(context),
//                     icon: const Icon(Icons.arrow_back_ios, color: mainColor, size: 24),
//                     splashRadius: 20,
//                   ),
//                   const Expanded(
//                     child: Text(
//                       'Welcome Back',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black87,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 48), // Balance the back button
//                 ],
//               ),
//             ),
            
//             // Scrollable Content
//             Expanded(
//               child: FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: SlideTransition(
//                   position: _slideAnimation,
//                   child: SingleChildScrollView(
//                     padding: const EdgeInsets.symmetric(horizontal: 24),
//                     child: Column(
//                       children: [
//                         const SizedBox(height: 20),
//                         // Decorative Header with Graphics
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                               colors: [
//                                 mainColor.withOpacity(0.1),
//                                 lightGreen.withOpacity(0.3),
//                               ],
//                             ),
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                           child: Column(
//                             children: [
//                               // Main Icon/Logo placeholder
//                               Container(
//                                 width: 80,
//                                 height: 80,
//                                 decoration: BoxDecoration(
//                                   color: mainColor,
//                                   borderRadius: BorderRadius.circular(4),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: mainColor.withOpacity(0.3),
//                                       blurRadius: 15,
//                                       offset: const Offset(0, 5),
//                                     ),
//                                   ],
//                                 ),
//                                 child: const Icon(
//                                   Icons.phone_android,
//                                   color: Colors.white,
//                                   size: 40,
//                                 ),
//                               ),
//                               const SizedBox(height: 20),
//                               const Text(
//                                 'Sign In',
//                                 style: TextStyle(
//                                   fontSize: 28,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.black87,
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               Text(
//                                 'Enter your credentials to access your account',
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey[600],
//                                   height: 1.4,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
                        
//                         const SizedBox(height: 40),
                        
//                         // Login Form
//                         Container(
//                           padding: const EdgeInsets.all(24),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(4),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.05),
//                                 blurRadius: 20,
//                                 offset: const Offset(0, 5),
//                               ),
//                             ],
//                           ),
//                           child: Form(
//                             key: _formKey,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
                                
//                                 const SizedBox(height: 8),
//                                 IntlPhoneField(
//                                   decoration: InputDecoration(
//                                     hintText: 'Enter your phone number',
//                                     hintStyle: TextStyle(color: Colors.grey[400]),
//                                     filled: true,
//                                     fillColor: const Color(0xFFF8F9FA),
//                                     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(4),
//                                       borderSide: BorderSide(color: Colors.grey[200]!),
//                                     ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(4),
//                                       borderSide: BorderSide(color: Colors.grey[200]!),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(4),
//                                       borderSide: const BorderSide(color: mainColor, width: 2),
//                                     ),
//                                     prefixIcon: Icon(Icons.phone, color: Colors.grey[400]),
//                                   ),
//                                   initialCountryCode: 'TZ',
//                                   onSaved: (phone) => phoneNumber = phone,
//                                 ),
//                                 const SizedBox(height: 20),
                                
//                                 const SizedBox(height: 8),
//                                 TextFormField(
//                                   controller: _passwordController,
//                                   obscureText: _obscurePassword,
//                                   decoration: InputDecoration(
//                                     hintText: 'Enter your password',
//                                     hintStyle: TextStyle(color: Colors.grey[400]),
//                                     filled: true,
//                                     fillColor: const Color(0xFFF8F9FA),
//                                     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(4),
//                                       borderSide: BorderSide(color: Colors.grey[200]!),
//                                     ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(4),
//                                       borderSide: BorderSide(color: Colors.grey[200]!),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(4),
//                                       borderSide: const BorderSide(color: mainColor, width: 2),
//                                     ),
//                                     prefixIcon: Icon(Icons.lock_outline, color: Colors.grey[400]),
//                                     suffixIcon: IconButton(
//                                       icon: Icon(
//                                         _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
//                                         color: Colors.grey[400],
//                                       ),
//                                       onPressed: () {
//                                         setState(() => _obscurePassword = !_obscurePassword);
//                                       },
//                                     ),
//                                   ),
//                                   validator: (value) => (value == null || value.isEmpty) ? 'Please enter your password' : null,
//                                 ),
//                                 const SizedBox(height: 32),
//                                 SizedBox(
//                                   width: double.infinity,
//                                   child: ElevatedButton(
//                                     onPressed: loading ? null : _submitLogin,
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: mainColor,
//                                       foregroundColor: Colors.white,
//                                       minimumSize: const Size.fromHeight(54),
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                       elevation: 0,
//                                       shadowColor: mainColor.withOpacity(0.3),
//                                     ),
//                                     child: loading
//                                         ? const SizedBox(
//                                             height: 20,
//                                             width: 20,
//                                             child: CircularProgressIndicator(
//                                               color: Colors.white,
//                                               strokeWidth: 2,
//                                             ),
//                                           )
//                                         : const Text(
//                                             'Sign In',
//                                             style: TextStyle(
//                                               fontSize: 16,
//                                               fontWeight: FontWeight.w600,
//                                             ),
//                                           ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
                        
//                         const SizedBox(height: 32),
                        
//                         // Register Link
//                         Container(
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(16),
//                             border: Border.all(color: Colors.grey[200]!),
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 "Don't have an account? ",
//                                 style: TextStyle(
//                                   color: Colors.grey[600],
//                                   fontSize: 14,
//                                 ),
//                               ),
//                               GestureDetector(
//                                 onTap: _navigateToRegister,
//                                 child: Text(
//                                   "Create Account",
//                                   style: TextStyle(
//                                     color: mainColor,
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
                        
//                         const SizedBox(height: 40),
                        
//                         // Decorative Bottom Elements
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Container(
//                               width: 8,
//                               height: 8,
//                               decoration: BoxDecoration(
//                                 color: mainColor.withOpacity(0.3),
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Container(
//                               width: 20,
//                               height: 8,
//                               decoration: BoxDecoration(
//                                 color: mainColor,
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Container(
//                               width: 8,
//                               height: 8,
//                               decoration: BoxDecoration(
//                                 color: mainColor.withOpacity(0.3),
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                             ),
//                           ],
//                         ),
                        
//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




















































// import 'package:flutter/material.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter/gestures.dart';
// import './registerScreen.dart'; // adjust this path if needed
// import 'package:samia_app/services/authService.dart';

// class PhoneLoginScreen extends StatefulWidget {
//   const PhoneLoginScreen({super.key});

//   @override
//   State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
// }

// class _PhoneLoginScreenState extends State<PhoneLoginScreen>
//     with SingleTickerProviderStateMixin {
//   String? phoneNumber;

//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;

//   static const Color mainColor = Color(0xFF44168E); // Main app color

//   @override
//   void initState() {
//     super.initState();
//     _controller =
//         AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
//     _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _navigateToRegister() {
//     Navigator.of(context).push(
//       PageRouteBuilder(
//         transitionDuration: const Duration(milliseconds: 500),
//         pageBuilder: (_, __, ___) => const RegisterScreen(),
//         transitionsBuilder: (_, animation, __, child) {
//           const begin = Offset(0.0, 1.0);
//           const end = Offset.zero;
//           final tween = Tween(begin: begin, end: end)
//               .chain(CurveTween(curve: Curves.easeInOut));
//           return SlideTransition(
//             position: animation.drive(tween),
//             child: child,
//           );
//         },
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: FadeTransition(
//           opacity: _fadeAnimation,
//           child: Column(
//             children: [
//               // Top Banner
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(vertical: 40),
//                 decoration: BoxDecoration(
//                   color: mainColor,
//                   borderRadius: const BorderRadius.only(
//                     bottomLeft: Radius.circular(24),
//                     bottomRight: Radius.circular(24),
//                   ),
//                 ),
//                 child: Column(
//                   children: [
//                     Text(
//                       'OTP',
//                       style: GoogleFonts.poppins(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     RichText(
//                       text: TextSpan(
//                         text: 'New user? ',
//                         style: GoogleFonts.poppins(color: Colors.white70),
//                         children: [
//                           TextSpan(
//                             text: 'Register',
//                             style: GoogleFonts.poppins(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                               decoration: TextDecoration.underline,
//                             ),
//                             recognizer: TapGestureRecognizer()..onTap = _navigateToRegister,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // OTP Request Form
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(24.0),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const SizedBox(height: 24),
//                       // OTP Description
//                       Text(
//                         'Enter your phone number to receive a verification code via SMS.',
//                         textAlign: TextAlign.center,
//                         style: GoogleFonts.poppins(
//                           fontSize: 16,
//                           color: Colors.grey[700],
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       const SizedBox(height: 24),

//                       // Phone Number Field
//                       IntlPhoneField(
//                         decoration: const InputDecoration(
//                           labelText: 'Phone Number',
//                           border: OutlineInputBorder(),
//                         ),
//                         initialCountryCode: 'TZ',
//                         onChanged: (phone) {
//                           phoneNumber = phone.completeNumber;
//                         },
//                       ),
//                       const SizedBox(height: 24),

//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: mainColor,
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           onPressed: () {
//                             if (phoneNumber == null || phoneNumber!.isEmpty) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text("Please enter a valid phone number"),
//                                 ),
//                               );
//                               return;
//                             }

//                             debugPrint('Sending OTP to: $phoneNumber');
//                             // TODO: Implement OTP send logic here
//                           },
//                           child: const Text(
//                             'Send',
//                             style: TextStyle(fontSize: 16),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
