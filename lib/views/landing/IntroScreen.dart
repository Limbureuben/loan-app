// import 'package:flutter/material.dart';
// import 'package:introduction_screen/introduction_screen.dart';

// class IntroScreen extends StatelessWidget {
//   const IntroScreen({Key? key}) : super(key: key);

//   static const Color mainColor = Color.fromARGB(255, 68, 22, 142);

//   void _onIntroEnd(BuildContext context) {
//     Navigator.of(context).pushReplacementNamed('/homepage');
//   }

//   PageViewModel buildPage({
//     required String image,
//     required String title,
//     required String description,
//   }) {
//     return PageViewModel(
//       titleWidget: Column(
//         children: const [
//           SizedBox(height: 16),
//           Text(
//             'PESA APP',
//             style: TextStyle(
//               fontSize: 40,
//               fontWeight: FontWeight.bold,
//               color: const Color(0xFF34BB78),
//             ),
//           ),
//           SizedBox(height: 16),
//         ],
//       ),
//       bodyWidget: Stack(
//         children: [
//           // Decorative bubbles in the background
//           Positioned(
//             top: -60,
//             left: -60,
//             child: _buildBubble(140),
//           ),
//           Positioned(
//             top: 100,
//             right: -30,
//             child: _buildBubble(60),
//           ),
//           Positioned(
//             bottom: -40,
//             left: 20,
//             child: _buildBubble(80),
//           ),
//           Positioned(
//             bottom: 100,
//             right: 20,
//             child: _buildBubble(100),
//           ),
//           // Main content
//           Center(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Image.asset(
//                     image,
//                     height: 250,
//                   ),
//                   const SizedBox(height: 30),
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: const Color(0xFF34BB78),
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 12),
//                   Text(
//                     description,
//                     style: const TextStyle(
//                       fontSize: 14,
//                       color: Colors.black54,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   static Widget _buildBubble(double size) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         color: const Color(0xFF34BB78).withOpacity(0.1),
//         shape: BoxShape.circle,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return IntroductionScreen(
//       globalBackgroundColor: Colors.white,
//       pages: [
//         buildPage(
//           image: 'assets/images/illution.png',
//           title: 'APPLY FOR LOAN',
//           description:
//               'Easily apply for personal loans directly through the app with quick approval.',
//         ),
//         buildPage(
//           image: 'assets/images/illution.png',
//           title: 'FLEXIBLE REPAYMENT',
//           description:
//               'Choose repayment plans that suit your budget with transparent terms and no hidden fees.',
//         ),
//         buildPage(
//           image: 'assets/images/illution.png',
//           title: 'SECURE AND TRUSTED',
//           description:
//               'Your data is safe with us, and you can track your loan status anytime within the app.',
//         ),
//       ],
//       onDone: () => _onIntroEnd(context),
//       onSkip: () => _onIntroEnd(context),
//       showSkipButton: true,
//       skip: const Text('SKIP', style: TextStyle(color: const Color(0xFF34BB78))),
//       next: const Text('NEXT', style: TextStyle(color: const Color(0xFF34BB78))),
//       done: const Text(
//         'STARTED',
//         style: TextStyle(color: const Color(0xFF34BB78), fontWeight: FontWeight.bold),
//       ),
//       dotsDecorator: const DotsDecorator(
//         activeColor: const Color(0xFF34BB78),
//         color: Colors.grey,
//         size: Size(10.0, 10.0),
//         activeSize: Size(22.0, 10.0),
//         activeShape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.all(Radius.circular(25.0)),
//         ),
//       ),
//     );
//   }
// }







import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:flutter_animate/flutter_animate.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({Key? key}) : super(key: key);

  static const Color mainColor = Color(0xFF34BB78);
  static const Color secondaryColor = Color(0xFF5CDB95);

  void _onIntroEnd(BuildContext context) {
    Navigator.of(context).pushReplacementNamed('/homepage');
  }

  PageViewModel buildPage({
    required String image,
    required String title,
    required String description,
  }) {
    return PageViewModel(
      decoration: const PageDecoration(
        titleTextStyle: TextStyle(fontSize: 0), // Hide default title
        bodyPadding: EdgeInsets.zero,
      ),
      titleWidget: Column(
        children: [
          const SizedBox(height: 40),
          Text(
            'PESA APP',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: mainColor,
              shadows: [
                Shadow(
                  blurRadius: 10,
                  color: secondaryColor.withOpacity(0.3),
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 500.ms).slide(begin: const Offset(0, -0.2)),
          const SizedBox(height: 16),
        ],
      ),
      bodyWidget: Stack(
        children: [
          // Floating coins animation only (bubbles removed)
          Positioned(
            top: 150,
            left: 30,
            child: _buildFloatingCoin(Icons.monetization_on, size: 24, delay: 200.ms),
          ),
          Positioned(
            top: 80,
            right: 40,
            child: _buildFloatingCoin(Icons.attach_money, size: 32, delay: 500.ms),
          ),
          Positioned(
            bottom: 150,
            left: 50,
            child: _buildFloatingCoin(Icons.savings, size: 28, delay: 700.ms),
          ),
          
          // Main content
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    image,
                    height: 250,
                  )
                      .animate()
                      .fadeIn(delay: 400.ms)
                      .scale(duration: 600.ms),
                  const SizedBox(height: 30),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF34BB78),
                    ),
                    textAlign: TextAlign.center,
                  )
                      .animate()
                      .fadeIn(delay: 600.ms)
                      .slide(begin: const Offset(0, 0.2)),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Text(
                      description,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 800.ms)
                      .slide(begin: const Offset(0, 0.3)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingCoin(IconData icon, {double size = 24, Duration delay = Duration.zero}) {
    return Icon(icon, size: size, color: mainColor.withOpacity(0.6))
        .animate(delay: delay, onPlay: (controller) => controller.repeat())
        .fadeIn(duration: 1000.ms)
        .move(
          duration: 3000.ms,
          curve: Curves.easeInOut,
          begin: const Offset(0, 0),
          end: const Offset(0, -20),
        )
        .then(delay: 500.ms)
        .move(end: const Offset(0, 0));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        globalBackgroundColor: Colors.white,
        pages: [
          buildPage(
            image: 'assets/images/illution.png',
            title: 'APPLY FOR LOAN',
            description:
                'Easily apply for personal loans directly through the app with quick approval.',
          ),
          buildPage(
            image: 'assets/images/illution.png',
            title: 'FLEXIBLE REPAYMENT',
            description:
                'Choose repayment plans that suit your budget with transparent terms and no hidden fees.',
          ),
          buildPage(
            image: 'assets/images/illution.png',
            title: 'SECURE AND TRUSTED',
            description:
                'Your data is safe with us, and you can track your loan status anytime within the app.',
          ),
        ],
        onDone: () => _onIntroEnd(context),
        onSkip: () => _onIntroEnd(context),
        showSkipButton: true,
        skip: Text(
          'SKIP',
          style: TextStyle(
            color: mainColor,
            fontWeight: FontWeight.w600,
          ),
        ).animate().fadeIn(delay: 1000.ms),
        next: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: mainColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'NEXT',
            style: TextStyle(color: Colors.white),
          ),
        ).animate().fadeIn(delay: 1000.ms),
        done: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          decoration: BoxDecoration(
            color: mainColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: mainColor.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Text(
            'START',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ).animate().fadeIn(delay: 1000.ms),
        dotsDecorator: DotsDecorator(
          activeColor: mainColor,
          color: Colors.grey.withOpacity(0.5),
          size: const Size(12.0, 12.0),
          activeSize: const Size(24.0, 12.0),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.0),
          ),
          spacing: const EdgeInsets.symmetric(horizontal: 4),
        ),
        curve: Curves.easeInOut,
        animationDuration: 800,
      ),
    );
  }
}