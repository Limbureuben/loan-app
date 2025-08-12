// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// import 'analytic.dart';
// import 'page_application.dart';

// class LoanSelectionPage extends StatefulWidget {
//   const LoanSelectionPage({super.key});

//   static const Color primaryColor = Color(0xFF06923E);
//   static const Color secondaryColor = Color(0xFF0EB253);
//   static const Color backgroundColor = Color(0xFFF3F6FD);
//   static const Color cardColor = Colors.white;

//     static const Color mainColor = Color(0xFF06923E);
//   static const Color lightGreen = Color(0xFFE8F5E8);

//   @override
//   State<LoanSelectionPage> createState() => _LoanSelectionPageState();
// }

// class _LoanSelectionPageState extends State<LoanSelectionPage> 
//     with TickerProviderStateMixin {
//   late AnimationController _mainController;
//   late AnimationController _cardController;
//   late AnimationController _pulseController;
  
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _pulseAnimation;


//   @override
//   void initState() {
//     super.initState();
//     _initAnimations();
//     _startAnimations();
//   }

//     int _selectedIndex = 0;

//   final List<Widget> _pages = const [
//     LoanSelectionPage(),        // Default page
//     RepaymentPage(),
//     // AnalyticsPage(),
//     // ProfilePage(),
//   ];

//   void _initAnimations() {
//     _mainController = AnimationController(
//       duration: const Duration(milliseconds: 1000),
//       vsync: this,
//     );
    
//     _cardController = AnimationController(
//       duration: const Duration(milliseconds: 800),
//       vsync: this,
//     );
    
//     _pulseController = AnimationController(
//       duration: const Duration(milliseconds: 1500),
//       vsync: this,
//     );

//     _fadeAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _mainController,
//       curve: Curves.easeInOut,
//     ));

//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.3),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _mainController,
//       curve: Curves.elasticOut,
//     ));

//     _scaleAnimation = Tween<double>(
//       begin: 0.8,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _cardController,
//       curve: Curves.bounceOut,
//     ));

//     _pulseAnimation = Tween<double>(
//       begin: 1.0,
//       end: 1.05,
//     ).animate(CurvedAnimation(
//       parent: _pulseController,
//       curve: Curves.easeInOut,
//     ));
//   }

//   void _startAnimations() {
//     _mainController.forward();
//     Future.delayed(const Duration(milliseconds: 300), () {
//       _cardController.forward();
//     });
//     _pulseController.repeat(reverse: true);
//   }

//   @override
//   void dispose() {
//     _mainController.dispose();
//     _cardController.dispose();
//     _pulseController.dispose();
//     super.dispose();
//   }

//   void _navigateToLoanApplication() {
//   Navigator.of(context).pushReplacement(
//     MaterialPageRoute(builder: (context) => ApplicationScreen()),
//   );
// }



//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;

//     return Scaffold(
//       backgroundColor: LoanSelectionPage.backgroundColor,
//       body: SafeArea(
//         child: FadeTransition(
//           opacity: _fadeAnimation,
//           child: SlideTransition(
//             position: _slideAnimation,
//             child: CustomScrollView(
//               physics: const BouncingScrollPhysics(),
//               slivers: [
//                 SliverAppBar(
//                   expandedHeight: 100,
//                   floating: false,
//                   pinned: true,
//                   elevation: 0,
//                   backgroundColor: Colors.transparent,
//                   flexibleSpace: FlexibleSpaceBar(
//                     title: Text(
//                       'Loan Services',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         color: LoanSelectionPage.primaryColor,
//                         fontSize: 20,
//                       ),
//                     ),
//                     centerTitle: true,
//                   ),
//                   actions: [
//                     IconButton(
//                       icon: const Icon(Icons.notifications_outlined),
//                       color: LoanSelectionPage.primaryColor,
//                       onPressed: () {},
//                     ),
//                   ],
//                 ),
//                 SliverPadding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   sliver: SliverList(
//                     delegate: SliverChildListDelegate([
//                       const SizedBox(height: 10),
//                       // _buildHeaderCard(screenWidth),
//                       _buildHeaderCard(context),
//                       const SizedBox(height: 20),
//                       _buildQuickActionsRow(),
//                       const SizedBox(height: 20),
//                       _buildGiftBanner(),
//                       const SizedBox(height: 25),
//                       _buildSectionTitle('Available Loans'),
//                       const SizedBox(height: 15),
//                       _buildLoanList(),
//                       const SizedBox(height: 100),
//                     ]),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       bottomNavigationBar: _buildBottomBar(),
//       floatingActionButton: _buildFloatingActionButton(),
//     );
//   }





//   Widget _buildHeaderCard(BuildContext context) {
//   final double screenWidth = MediaQuery.of(context).size.width;

//   return ScaleTransition(
//     scale: _scaleAnimation,
//     child: Container(
//       width: screenWidth,
//       padding: const EdgeInsets.all(25),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF0EB253), Color(0xFF06923E)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: LoanSelectionPage.primaryColor.withOpacity(0.3),
//             blurRadius: 15,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Maximum amount',
//                     style: GoogleFonts.poppins(
//                       color: Colors.white70,
//                       fontSize: 14,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     'Tsh 80,000.00',
//                     style: GoogleFonts.poppins(
//                       color: Colors.white,
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//               Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Icon(
//                   Icons.account_balance_wallet,
//                   color: Colors.white,
//                   size: 30,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: const [
//               _LoanTag(label: '5 minutes', icon: Icons.timer),
//               _LoanTag(label: 'Unsecured', icon: Icons.security),
//             ],
//           ),
//           const SizedBox(height: 25),
//           AnimatedBuilder(
//             animation: _pulseAnimation,
//             builder: (context, child) => Transform.scale(
//               scale: _pulseAnimation.value,
//               child: SizedBox(
//                 width: screenWidth, // Responsive width
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: _navigateToLoanApplication,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     foregroundColor: LoanSelectionPage.primaryColor,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     elevation: 3,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Icon(Icons.flash_on),
//                       const SizedBox(width: 8),
//                       Text(
//                         'Apply Now',
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }


//   Widget _buildQuickActionsRow() {
//     return Row(
//       children: [
//         Expanded(
//           child: _buildQuickAction(
//             'Check Status',
//             Icons.assignment_turned_in,
//             Colors.blue,
//             () {},
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: _buildQuickAction(
//             'Calculator',
//             Icons.calculate,
//             Colors.orange,
//             () {},
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: _buildQuickAction(
//             'History',
//             Icons.history,
//             Colors.purple,
//             () {},
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildQuickAction(String title, IconData icon, Color color, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(15),
//           boxShadow: [
//             BoxShadow(
//               color: color.withOpacity(0.1),
//               blurRadius: 10,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, color: color, size: 24),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               title,
//               style: GoogleFonts.poppins(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.grey[700],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildGiftBanner() {
//     return GestureDetector(
//       onTap: () {},
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.orange[100]!, Colors.orange[50]!],
//             begin: Alignment.centerLeft,
//             end: Alignment.centerRight,
//           ),
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(color: Colors.orange[200]!),
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.orange,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(Icons.card_giftcard, color: Colors.white, size: 20),
//             ),
//             const SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Special Offer!',
//                     style: GoogleFonts.poppins(
//                       color: Colors.orange[800],
//                       fontWeight: FontWeight.w600,
//                       fontSize: 14,
//                     ),
//                   ),
//                   Text(
//                     'Get cash gifts with your loan',
//                     style: GoogleFonts.poppins(
//                       color: Colors.orange[700],
//                       fontSize: 12,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Icon(Icons.arrow_forward_ios, size: 16, color: Colors.orange[700]),
//           ],
//         ),
//       ),
//     );
//   }



//   Widget _buildSectionTitle(String title) {
//     return Row(
//       children: [
//         Text(
//           title,
//           style: GoogleFonts.poppins(
//             fontSize: 18,
//             fontWeight: FontWeight.w600,
//             color: Colors.grey[800],
//           ),
//         ),
//         const SizedBox(width: 8),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//           decoration: BoxDecoration(
//             color: LoanSelectionPage.primaryColor.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Text(
//             'NEW',
//             style: GoogleFonts.poppins(
//               fontSize: 10,
//               fontWeight: FontWeight.w600,
//               color: LoanSelectionPage.primaryColor,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildLoanList() {
//     return Column(
//       children: [
//         _buildLoanCard(
//           title: 'Swift Bank Loan',
//           subtitle: 'Fast approval process',
//           amount: 'Tsh 30,000',
//           interest: '0.20%',
//           period: '30 days',
//           tags: const ['speed', 'popular'],
//           color: Colors.green,
//           onApply: _navigateToLoanApplication,
//         ),
//         const SizedBox(height: 16),
//         _buildLoanCard(
//           title: 'Operating Loan',
//           subtitle: 'For business operations',
//           amount: 'Tsh 2,000',
//           interest: '0.10%',
//           period: '14 days',
//           tags: const ['low rate'],
//           color: Colors.blue,
//           onApply: _navigateToLoanApplication,
//         ),
//         const SizedBox(height: 16),
//         _buildLoanCard(
//           title: 'Emergency Loan',
//           subtitle: 'Quick cash for emergencies',
//           amount: 'Tsh 15,000',
//           interest: '0.15%',
//           period: '21 days',
//           tags: const ['instant'],
//           color: Colors.orange,
//           onApply: _navigateToLoanApplication,
//         ),
//       ],
//     );
//   }

//   Widget _buildLoanCard({
//     required String title,
//     required String subtitle,
//     required String amount,
//     required String interest,
//     required String period,
//     required List<String> tags,
//     required Color color,
//     required VoidCallback onApply,
//   }) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 15,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Icon(Icons.account_balance, color: color, size: 24),
//               ),
//               const SizedBox(width: 15),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: GoogleFonts.poppins(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.grey[800],
//                       ),
//                     ),
//                     Text(
//                       subtitle,
//                       style: GoogleFonts.poppins(
//                         fontSize: 12,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Wrap(
//                 spacing: 6,
//                 children: tags.map((tag) {
//                   return Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                     decoration: BoxDecoration(
//                       color: color.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       tag,
//                       style: GoogleFonts.poppins(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w500,
//                         color: color,
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       amount,
//                       style: GoogleFonts.poppins(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.grey[800],
//                       ),
//                     ),
//                     Text(
//                       '$interest monthly • $period term',
//                       style: GoogleFonts.poppins(
//                         fontSize: 12,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               ElevatedButton(
//                 onPressed: onApply,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: color,
//                   padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   elevation: 2,
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Icon(Icons.send, size: 16),
//                     const SizedBox(width: 6),
//                     Text(
//                       'Apply',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFloatingActionButton() {
//     return FloatingActionButton.extended(
//       onPressed: _navigateToLoanApplication,
//       backgroundColor: LoanSelectionPage.primaryColor,
//       icon: const Icon(Icons.add),
//       label: Text(
//         'New Loan',
//         style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//       ),
//     );
//   }

//   Widget _buildBottomBar() {
//     return BottomNavigationBar(
//       currentIndex: _selectedIndex,
//       onTap: (index) => setState(() => _selectedIndex = index),
//       selectedItemColor: LoanSelectionPage.primaryColor,
//       unselectedItemColor: Colors.grey,
//       selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
//       unselectedLabelStyle: GoogleFonts.poppins(),
//       type: BottomNavigationBarType.fixed,
//       elevation: 8,
//       items: const [
//         BottomNavigationBarItem(
//           icon: Icon(Icons.account_balance_wallet_outlined),
//           activeIcon: Icon(Icons.account_balance_wallet),
//           label: 'Loans',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.swap_horiz_outlined),
//           activeIcon: Icon(Icons.swap_horiz),
//           label: 'Repayment',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.bar_chart_outlined),
//           activeIcon: Icon(Icons.bar_chart),
//           label: 'Analytics',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.person_outline),
//           activeIcon: Icon(Icons.person),
//           label: 'Profile',
//         ),
//       ],
//     );
//   }

// }

// class _LoanTag extends StatelessWidget {
//   final String label;
//   final IconData icon;
  
//   const _LoanTag({
//     required this.label,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.2),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.white.withOpacity(0.3)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, color: Colors.white, size: 14),
//           const SizedBox(width: 6),
//           Text(
//             label,
//             style: GoogleFonts.poppins(
//               color: Colors.white,
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class LoanApplicationScreen extends StatelessWidget {
//   const LoanApplicationScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Loan Application'),
//         backgroundColor: LoanSelectionPage.primaryColor,
//       ),
//       body: const Center(
//         child: Text('Your Enhanced Loan Application Form Goes Here'),
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'setting.dart';
import 'analytic.dart';
import 'notifications.dart';
import 'profile.dart';
import 'page_application.dart';

class LoanSelectionPage extends StatefulWidget {
  const LoanSelectionPage({super.key});
  

  static const Color mainColor = Color(0xFF34BB78);
  static const Color lightGreen = Color(0xFFE8F5E8);

  @override
  State<LoanSelectionPage> createState() => _LoanSelectionPageState();
}

class _LoanSelectionPageState extends State<LoanSelectionPage> 
    with TickerProviderStateMixin {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();
  
  late AnimationController _mainController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late AnimationController _cardController;
  late Animation<double> _scaleAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _startAnimations();
  }

  void _initAnimations() {
    _mainController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _cardController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _mainController,
      curve: Curves.elasticOut,
    ));

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _cardController, curve: Curves.bounceOut),
    );

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  void _startAnimations() {
    _mainController.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      _cardController.forward();
    });
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _mainController.dispose();
    _cardController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _navigateToLoanApplication() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ApplicationScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) => setState(() => _selectedIndex = index),
        children: [
          _LoanContentPage(
            fadeAnimation: _fadeAnimation,
            slideAnimation: _slideAnimation,
            scaleAnimation: _scaleAnimation,
            pulseAnimation: _pulseAnimation,
            onApply: _navigateToLoanApplication,
          ),
          const RepaymentPage(),
          
          const ProfilePage(),
          const SettingsPage(),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildBottomBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
        if (index != _selectedIndex) {
          setState(() => _selectedIndex = index);
          _pageController.jumpToPage(index);
        }
      },
      selectedItemColor: LoanSelectionPage.mainColor,
      unselectedItemColor: Colors.grey[600],
      selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 12),
      unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      backgroundColor: Colors.white,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.account_balance_wallet_outlined),
          activeIcon: Icon(Icons.account_balance_wallet),
          label: 'Loans',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.swap_horiz_outlined),
          activeIcon: Icon(Icons.swap_horiz),
          label: 'Repayment',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings),
          activeIcon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ],
    );
  }
}

class _LoanContentPage extends StatelessWidget {
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final Animation<double> scaleAnimation;
  final Animation<double> pulseAnimation;
  final VoidCallback onApply;

  const _LoanContentPage({
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.scaleAnimation,
    required this.pulseAnimation,
    required this.onApply,
  });




  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Scaffold(
      backgroundColor: LoanSelectionPage.lightGreen,
      body: SafeArea(
        child: FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: slideAnimation,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  expandedHeight: isSmallScreen ? 80 : 100,
                  floating: false,
                  pinned: true,
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    color: LoanSelectionPage.mainColor,
                    onPressed: () {
                      //nothing to happen
                    },
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      'Loan Services',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: LoanSelectionPage.mainColor,
                        fontSize: isSmallScreen ? 18 : 20,
                      ),
                    ),
                    centerTitle: true,
                    titlePadding: const EdgeInsets.only(bottom: 16),
                  ),
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: IconButton(
                        icon: Badge(
                          child: const Icon(Icons.notifications_outlined),
                          smallSize: 8,
                          padding: EdgeInsets.zero,
                        ),
                        color: LoanSelectionPage.mainColor,
                        iconSize: 24,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const NotificationsPage())
                            );
                        },
                      ),
                    ),
                  ],
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 16 : 20,
                    vertical: 8,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      const SizedBox(height: 8),
                      _buildHeaderCard(context),
                      const SizedBox(height: 24),
                      _buildQuickActionsRow(),
                      const SizedBox(height: 24),
                      _buildGiftBanner(),
                      const SizedBox(height: 28),
                      _buildSectionTitle('Available Loans'),
                      const SizedBox(height: 12),
                      _buildLoanList(),
                      SizedBox(height: MediaQuery.of(context).padding.bottom + 80),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onApply,
        backgroundColor: LoanSelectionPage.mainColor,
        icon: const Icon(Icons.add),
        label: Text(
          'New Loan',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }



  Widget _buildHeaderCard(BuildContext context) {
    return ScaleTransition(
      scale: scaleAnimation,
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF34BB78), Color(0xFF34BB78)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: LoanSelectionPage.mainColor.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Maximum amount',
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Tsh 80,000.00',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _LoanTag(label: '5 minutes', icon: Icons.timer),
                _LoanTag(label: 'Unsecured', icon: Icons.security),
              ],
            ),
            const SizedBox(height: 25),
            AnimatedBuilder(
              animation: pulseAnimation,
              builder: (context, child) => Transform.scale(
                scale: pulseAnimation.value,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: onApply,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: LoanSelectionPage.mainColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.flash_on),
                        const SizedBox(width: 8),
                        Text(
                          'Apply Now',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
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

  Widget _buildQuickActionsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildQuickAction(
            'Check Status',
            Icons.assignment_turned_in,
            Colors.blue,
            () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildQuickAction(
            'Calculator',
            Icons.calculate,
            Colors.orange,
            () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildQuickAction(
            'History',
            Icons.history,
            Colors.purple,
            () {},
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAction(String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGiftBanner() {
    return GestureDetector(
      onTap: () {},
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange[100]!, Colors.orange[50]!],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.orange[200]!),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.card_giftcard, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Special Offer!',
                    style: GoogleFonts.poppins(
                      color: Colors.orange[800],
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    'Get cash gifts with your loan',
                    style: GoogleFonts.poppins(
                      color: Colors.orange[700],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.orange[700]),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: LoanSelectionPage.mainColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'NEW',
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: LoanSelectionPage.mainColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoanList() {
    return Column(
      children: [
        _buildLoanCard(
          title: 'Loan for',
          subtitle: 'Fast approval process',
          amount: 'Tsh 20,000',
          interest: '0.20%',
          period: '7 days',
          tags: const ['speed', 'popular'],
          color: const Color(0xFF34BB78),
        ),
        const SizedBox(height: 20),
        _buildLoanCard(
          title: 'Operating Loan',
          subtitle: 'For business operations',
          amount: 'Tsh 30,000',
          interest: '0.10%',
          period: '7 days',
          tags: const ['low rate'],
          color: Colors.blue,
        ),
        const SizedBox(height: 20),
        _buildLoanCard(
          title: 'Emergency Loan',
          subtitle: 'Quick cash for emergencies',
          amount: 'Tsh 40,000',
          interest: '0.15%',
          period: '7 days',
          tags: const ['instant'],
          color: Colors.orange,
        ),
      ],
    );
  }

  Widget _buildLoanCard({
    required String title,
    required String subtitle,
    required String amount,
    required String interest,
    required String period,
    required List<String> tags,
    required Color color,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.account_balance, color: color, size: 24),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                      ),
                    ),
                    Text(
                      subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Wrap(
                spacing: 6,
                children: tags.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      tag,
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: color,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      amount,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    Text(
                      '$interest monthly • $period term',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: onApply,
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.send, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      'Apply',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LoanTag extends StatelessWidget {
  final String label;
  final IconData icon;
  
  const _LoanTag({
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}