import 'package:flutter/material.dart';
import 'package:samia_app/views/authentication/registerScreen.dart';
import 'views/authentication/loginScreen.dart';
import 'views/authentication/registration_otp.dart';
import 'views/landing/IntroScreen.dart';
import 'views/authentication/registerScreen.dart';
import 'views/landing/home_screen.dart';
import 'views/screens/analytic.dart';
import 'views/screens/page_application.dart';
import 'views/screens/repayment_screen.dart';
import 'views/screens/request_loan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SAMIA MKOPO',
      initialRoute: '/',

      routes: {
        '/': (context) => const IntroScreen(),
        '/register': (context) => const RegisterScreen(),
        '/login': (context) => const PhoneLoginScreen(),
        '/homepage': (context) => HomeScreen(),
        '/loan': (context) => const LoanSelectionPage(),
        '/application': (context) => ApplicationScreen(),
        '/repayment': (context) => const RepaymentScreen(),
        '/pay': (context) => const RepaymentPage(),
        '/otp': (context) => RegistrationScreen(),
      },
    );
  }
}
