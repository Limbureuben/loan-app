// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter_animate/flutter_animate.dart';

// import '../../services/userService.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   bool _isEditing = false;

//   // Use TextEditingControllers as before
//   final TextEditingController _nameController = TextEditingController(text: "Loading...");
//   final TextEditingController _emailController = TextEditingController(text: "Loading...");
//   final TextEditingController _phoneController = TextEditingController(text: "Loading...");
//   final TextEditingController _nidaController = TextEditingController(text: "Loading...");

//   // Stats and amounts stored here, default to zeros/empty
//   int totalLoansSuccess = 0;
//   int totalLoans = 0;
//   int totalLoansRejected = 0;
//   String totalSuccessAmount = "0";
//   String totalPendingAmount = "0";
//   String totalRejectedAmount = "0";

//   @override
//   void initState() {
//     super.initState();
//     _loadProfile();
//   }

//   Future<void> _loadProfile() async {
//     try {
//       final profile = await ProfileService().fetchProfile();

//       setState(() {
//         _nameController.text = profile['username'] ?? '';
//         _emailController.text = profile['username'] ?? ''; // email replaced by username as requested
//         _phoneController.text = profile['phone'] ?? '';
//         _nidaController.text = profile['national_id'] ?? '';

//         totalLoansSuccess = profile['total_success'] ?? 0;
//         totalLoans = profile['total_loans'] ?? 0;
//         totalLoansRejected = profile['total_rejected'] ?? 0;

//         totalSuccessAmount = profile['total_success_amount']?.toString() ?? "0";
//         totalPendingAmount = profile['total_pending_amount']?.toString() ?? "0";
//         totalRejectedAmount = profile['total_rejected_amount']?.toString() ?? "0";
//       });
//     } catch (e) {
//       // Handle error, for example:
//       setState(() {
//         _nameController.text = "Error loading profile";
//         _emailController.text = "";
//         _phoneController.text = "";
//         _nidaController.text = "";
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _nidaController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             expandedHeight: 250,
//             floating: false,
//             pinned: true,
//             flexibleSpace: FlexibleSpaceBar(
//               title: Text(
//                 'My Profile',
//                 style: GoogleFonts.poppins(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w600,
//                   shadows: [
//                     Shadow(
//                       color: Colors.black.withOpacity(0.3),
//                       blurRadius: 4,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//               ),
//               centerTitle: true,
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Image.asset(
//                     'assets/images/illution.png',
//                     fit: BoxFit.cover,
//                   ),
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.bottomCenter,
//                         end: Alignment.topCenter,
//                         colors: [
//                           Colors.black.withOpacity(0.7),
//                           Colors.transparent,
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             actions: [
//               IconButton(
//                 icon: Icon(_isEditing ? Icons.check : Icons.edit),
//                 onPressed: () {
//                   setState(() {
//                     _isEditing = !_isEditing;
//                   });
//                 },
//               ),
//             ],
//           ),
//           SliverList(
//             delegate: SliverChildListDelegate([
//               _buildProfileHeader(),
//               _buildProfileSection(),
//               _buildStatsSection(),
//               _buildRecentActivity(),
//             ]),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildProfileHeader() {
//     return Container(
//       margin: const EdgeInsets.only(top: 20),
//       child: Column(
//         children: [
//           Stack(
//             alignment: Alignment.center,
//             children: [
//               Container(
//                 width: 120,
//                 height: 120,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [
//                       Colors.blue.shade400,
//                       Colors.purple.shade400,
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.2),
//                       blurRadius: 10,
//                       spreadRadius: 2,
//                     ),
//                   ],
//                 ),
//               ).animate().scale(duration: 600.ms).shake(delay: 300.ms),
//               CircleAvatar(
//                 radius: 56,
//                 backgroundColor: Colors.white,
//                 child: CircleAvatar(
//                   radius: 52,
//                   backgroundImage: const AssetImage('assets/images/illution.png'),
//                   child: _isEditing
//                       ? Container(
//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.5),
//                             shape: BoxShape.circle,
//                           ),
//                           child: const Icon(
//                             Icons.camera_alt,
//                             color: Colors.white,
//                             size: 30,
//                           ),
//                         ).animate().fadeIn()
//                       : null,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           _isEditing
//               ? Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 40),
//                   child: TextField(
//                     controller: _nameController,
//                     textAlign: TextAlign.center,
//                     style: GoogleFonts.poppins(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     decoration: const InputDecoration(
//                       border: InputBorder.none,
//                     ),
//                   ),
//                 )
//               : Text(
//                   _nameController.text,
//                   style: GoogleFonts.poppins(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ).animate().fadeIn(duration: 500.ms),
//           const SizedBox(height: 8),
//           Text(
//             'Premium Member',
//             style: GoogleFonts.poppins(
//               color: Colors.amber.shade700,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 20),
//         ],
//       ),
//     );
//   }

//   Widget _buildProfileSection() {
//     return Card(
//       margin: const EdgeInsets.all(16),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       elevation: 2,
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildInfoRow(Icons.person, 'username', _emailController, _isEditing),
//             const Divider(height: 24),
//             _buildInfoRow(Icons.phone, 'Phone', _phoneController, _isEditing),
//             const Divider(height: 24),
//             _buildInfoRow(Icons.location_on, 'National Card', _nidaController, _isEditing),
//             const SizedBox(height: 10),
//             if (_isEditing)
//               ElevatedButton(
//                 onPressed: () {
//                   // Save action if you want to implement
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blue.shade600,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                   minimumSize: const Size(double.infinity, 50),
//                 ),
//                 child: Text(
//                   'Save Changes',
//                   style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
//                 ),
//               ).animate().slideX(begin: 1, duration: 500.ms),
//           ],
//         ),
//       ).animate().fadeIn(delay: 200.ms),
//     );
//   }

//   Widget _buildInfoRow(
//     IconData icon,
//     String label,
//     TextEditingController controller,
//     bool isEditing,
//   ) {
//     return Row(
//       children: [
//         Icon(icon, color: Colors.blue.shade600),
//         const SizedBox(width: 16),
//         Expanded(
//           child: isEditing
//               ? TextField(
//                   controller: controller,
//                   decoration: InputDecoration(
//                     labelText: label,
//                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                   ),
//                 ).animate().scale(duration: 300.ms)
//               : Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(label, style: GoogleFonts.poppins(color: Colors.grey.shade600, fontSize: 12)),
//                     const SizedBox(height: 4),
//                     Text(controller.text, style: GoogleFonts.poppins(fontSize: 16)),
//                   ],
//                 ),
//         ),
//       ],
//     );
//   }

//   Widget _buildStatsSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildStatItem(totalLoansSuccess.toString(), 'Total Success'),
//           _buildStatItem(totalLoans.toString(), 'Total Loans'),
//           _buildStatItem(totalLoansRejected.toString(), 'Total Rejected'),
//         ],
//       ).animate().slideY(begin: 50, duration: 500.ms),
//     );
//   }

//   Widget _buildStatItem(String value, String label) {
//     return Column(
//       children: [
//         Container(
//           width: 80,
//           height: 80,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             shape: BoxShape.circle,
//             boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, spreadRadius: 2)],
//           ),
//           child: Center(
//             child: Text(
//               value,
//               style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue.shade700),
//             ),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(label, style: GoogleFonts.poppins(color: Colors.grey.shade600)),
//       ],
//     );
//   }

//   Widget _buildRecentActivity() {
//     final List<Map<String, dynamic>> activities = [
//       {
//         'title': 'Total Success Amount',
//         'date': 'Today',
//         'amount': '\$${totalSuccessAmount}',
//         'icon': Icons.check_circle,
//         'color': Colors.green
//       },
//       {
//         'title': 'Total Pending Amount',
//         'date': 'Yesterday',
//         'amount': '\$${totalPendingAmount}',
//         'icon': Icons.account_balance_wallet,
//         'color': Colors.blue
//       },
//       {
//         'title': 'Total Rejected Amount',
//         'date': '2 days ago',
//         'amount': '\$${totalRejectedAmount}',
//         'icon': Icons.description,
//         'color': Colors.orange
//       },
//     ];

//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Recent Activity',
//             style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
//           ).animate().fadeIn(delay: 400.ms),
//           const SizedBox(height: 16),
//           ...List.generate(activities.length, (index) {
//             final activity = activities[index];
//             return _buildActivityItem(
//               activity['title'] as String,
//               activity['date'] as String,
//               activity['amount'] as String,
//               activity['icon'] as IconData,
//               activity['color'] as Color,
//               index,
//             );
//           }),
//         ],
//       ),
//     );
//   }

//   Widget _buildActivityItem(String title, String date, String amount, IconData icon, Color color, int index) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           children: [
//             Container(
//               width: 50,
//               height: 50,
//               decoration: BoxDecoration(color: color.withOpacity(0.2), shape: BoxShape.circle),
//               child: Icon(icon, color: color),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                 Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
//                 Text(date, style: GoogleFonts.poppins(color: Colors.grey.shade600, fontSize: 12)),
//               ]),
//             ),
//             Text(amount, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.blue.shade700)),
//           ],
//         ),
//       ),
//     ).animate().scale(delay: (100 * index).ms);
//   }
// }



import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../services/userService.dart';


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isEditing = false;
  bool _isLoading = true;
  String errorMessage = '';

  // Controllers initialized empty, will set text after fetch
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _nidaController = TextEditingController();

  // Stats as strings to display
  String totalLoans = '0';
  String totalApproved = '0';
  String totalRejected = '0';
  String moneyApproved = '0';
  String moneyPending = '0';
  String moneyRejected = '0';

  final ProfileService _profileService = ProfileService();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final data = await _profileService.fetchProfile();

      setState(() {
        _nameController.text = data['username'] ?? '';
        _usernameController.text = data['username'] ?? '';
        _phoneController.text = data['phone'] ?? '';
        _nidaController.text = data['national_id'] ?? '';

        totalLoans = (data['total_applications'] ?? 0).toString();
        totalApproved = (data['total_approved'] ?? 0).toString();
        totalRejected = (data['total_rejected'] ?? 0).toString();

        moneyApproved = (data['money_approved'] ?? 0).toString();
        moneyPending = (data['money_pending'] ?? 0).toString();
        moneyRejected = (data['money_rejected'] ?? 0).toString();

        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load profile data';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _phoneController.dispose();
    _nidaController.dispose();
    super.dispose();
  }

  // @override
  // Widget build(BuildContext context) {
  //   if (_isLoading) {
  //     return const Scaffold(
  //       body: Center(child: CircularProgressIndicator()),
  //     );
  //   }
  //   if (errorMessage.isNotEmpty) {
  //     return Scaffold(
  //       body: Center(child: Text(errorMessage)),
  //     );
  //   }

  //   return Scaffold(
  //     backgroundColor: Colors.grey[100],
  //     body: CustomScrollView(
  //       slivers: [
  //         SliverAppBar(
  //           expandedHeight: 250,
  //           floating: false,
  //           pinned: true,
  //           flexibleSpace: FlexibleSpaceBar(
  //             title: Text(
  //               'My Profile',
  //               style: GoogleFonts.poppins(
  //                 color: Colors.white,
  //                 fontWeight: FontWeight.w600,
  //                 shadows: [
  //                   Shadow(
  //                     color: const Color(0xFF34BB78).withOpacity(0.3),
  //                     blurRadius: 4,
  //                     offset: const Offset(0, 2),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //             centerTitle: true,
  //             background: Stack(
  //               fit: StackFit.expand,
  //               children: [
  //                 Image.asset(
  //                   'assets/images/illution.png',
  //                   fit: BoxFit.cover,
  //                 ),
  //                 Container(
  //                   decoration: BoxDecoration(
  //                     gradient: LinearGradient(
  //                       begin: Alignment.bottomCenter,
  //                       end: Alignment.topCenter,
  //                       colors: [
  //                         Colors.black.withOpacity(0.7),
  //                         Colors.transparent,
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //           actions: [
  //             IconButton(
  //               icon: Icon(_isEditing ? Icons.check : Icons.edit),
  //               onPressed: () {
  //                 setState(() {
  //                   _isEditing = !_isEditing;
  //                 });
  //               },
  //             ),
  //           ],
  //         ),
  //         SliverList(
  //           delegate: SliverChildListDelegate([
  //             _buildProfileHeader(),
  //             _buildProfileSection(),
  //             _buildStatsSection(),
  //             _buildRecentActivity(),
  //           ]),
  //         ),
  //       ],
  //     ),
  //   );
  // }



  @override
Widget build(BuildContext context) {
  if (_isLoading) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
  if (errorMessage.isNotEmpty) {
    return Scaffold(
      body: Center(child: Text(errorMessage)),
    );
  }

  return WillPopScope(
    onWillPop: () async => false,
    child: Scaffold(
      backgroundColor: Colors.grey[100],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            expandedHeight: 250,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'My Profile',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  shadows: [
                    Shadow(
                      color: const Color(0xFF34BB78).withOpacity(0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
              centerTitle: true,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/illution.png',
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.7),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(_isEditing ? Icons.check : Icons.edit),
                onPressed: () {
                  setState(() {
                    _isEditing = !_isEditing;
                  });
                },
              ),
            ],
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              _buildProfileHeader(),
              _buildProfileSection(),
              _buildStatsSection(),
              _buildRecentActivity(),
            ]),
          ),
        ],
      ),
    ),
  );
}


  Widget _buildProfileHeader() {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 83, 222, 148),
                      const Color.fromARGB(255, 62, 132, 189),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ).animate().scale(duration: 600.ms).shake(delay: 300.ms),
              CircleAvatar(
                radius: 56,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 52,
                  backgroundImage: const AssetImage('assets/images/illution.png'),
                  child: _isEditing
                      ? Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 30,
                          ),
                        ).animate().fadeIn()
                      : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _isEditing
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: TextField(
                    controller: _nameController,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                    ),
                  ),
                )
              : Text(
                  _nameController.text,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 8),
          Text(
            'Premium Member',
            style: GoogleFonts.poppins(
              color: const Color(0xFF34BB78),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    return Card(
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personal Information',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildInfoRow(Icons.person, 'Username', _usernameController, _isEditing),
            const Divider(height: 24),
            _buildInfoRow(Icons.phone, 'Phone', _phoneController, _isEditing),
            const Divider(height: 24),
            _buildInfoRow(Icons.credit_card, 'National ID', _nidaController, _isEditing),
            const SizedBox(height: 10),
            if (_isEditing)
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF34BB78),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(
                  'Save Changes',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ).animate().slideX(begin: 1, duration: 500.ms),
          ],
        ),
      ).animate().fadeIn(delay: 200.ms),
    );
  }

  Widget _buildInfoRow(IconData icon, String label,
      TextEditingController controller, bool isEditing) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF34BB78)),
        const SizedBox(width: 16),
        Expanded(
          child: isEditing
              ? TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    labelText: label,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ).animate().scale(duration: 300.ms)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF34BB78),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      controller.text,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildStatsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(totalApproved, 'Loans Accepted'),
          _buildStatItem(totalLoans, 'Total Loans'),
          _buildStatItem(totalRejected, 'Loans Rejected'),
        ],
      ).animate().slideY(begin: 50, duration: 500.ms),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Center(
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF34BB78),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivity() {
    final List<Map<String, dynamic>> activities = [
      {'title': 'Loan Approved', 'date': 'Today', 'amount': '\Tsh ${moneyApproved}', 'icon': Icons.check_circle, 'color': Colors.green},
      {'title': 'Money Pending', 'date': 'Yesterday', 'amount': '\Tsh ${moneyPending}', 'icon': Icons.account_balance_wallet, 'color': Colors.blue},
      {'title': 'Money Rejected', 'date': '2 days ago', 'amount': '\Tsh ${moneyRejected}', 'icon': Icons.description, 'color': Colors.orange},
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Activity',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn(delay: 400.ms),
          const SizedBox(height: 16),
          ...List.generate(activities.length, (index) {
            final activity = activities[index];
            return _buildActivityItem(
              activity['title'] as String,
              activity['date'] as String,
              activity['amount'] as String,
              activity['icon'] as IconData,
              activity['color'] as Color,
              index,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String title, String date, String amount, IconData icon, Color color, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    date,
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              amount,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF34BB78),
              ),
            ),
          ],
        ),
      ),
    ).animate().scale(delay: (100 * index).ms);
  }
}
