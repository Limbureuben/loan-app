// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// import '../../services/applicationService.dart';

// class RepaymentPage extends StatefulWidget {
//   const RepaymentPage({super.key});

//   static const Color primaryColor = Color(0xFF34BB78);
//   static const Color backgroundColor = Color(0xFFF3F6FD);

//   @override
//   State<RepaymentPage> createState() => _RepaymentPageState();
// }

// class _RepaymentPageState extends State<RepaymentPage> {
//   final LoanService _loanService = LoanService();
//   List<Map<String, dynamic>> _pendingLoans = [];
//   List<Map<String, dynamic>> _historyLoans = []; // Changed from _confirmedLoans to _historyLoans
//   bool _isLoading = true;
//   String _errorMessage = '';
//   bool _isRefreshing = false;
//   bool _showHistory = false;

//   @override
//   void initState() {
//     super.initState();
//     _fetchPendingLoans();
//   }

//   Future<void> _fetchPendingLoans() async {
//     try {
//       if (!_isRefreshing) {
//         setState(() {
//           _isLoading = true;
//           _errorMessage = '';
//         });
//       }

//       final loans = await _loanService.fetchPendingLoans();
      
//       // Filter loans - pending first, then others for history
//       final pendingLoans = loans.where((loan) => 
//         loan['status'].toString().toLowerCase() == 'pending').toList();
        
//       final historyLoans = loans.where((loan) => 
//         loan['status'].toString().toLowerCase() == 'accepted' || 
//         loan['status'].toString().toLowerCase() == 'rejected').toList();

//       setState(() {
//         _pendingLoans = pendingLoans;
//         _historyLoans = historyLoans;
//         _isLoading = false;
//         _isRefreshing = false;
//       });
//     } catch (e) {
//       setState(() {
//         _errorMessage = e.toString();
//         _isLoading = false;
//         _isRefreshing = false;
//       });
//     }
//   }

//   Future<void> _handleRefresh() async {
//     setState(() => _isRefreshing = true);
//     await _fetchPendingLoans();
//   }

//   void _toggleHistory() {
//     setState(() {
//       _showHistory = !_showHistory;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: RepaymentPage.backgroundColor,
//       body: Stack(
//         children: [
//           RefreshIndicator(
//             onRefresh: _handleRefresh,
//             child: CustomScrollView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               slivers: [
//                 SliverAppBar(
//                   expandedHeight: 100,
//                   floating: false,
//                   pinned: true,
//                   elevation: 0,
//                   backgroundColor: Colors.transparent,
//                   flexibleSpace: FlexibleSpaceBar(
//                     title: Text(
//                       'My Loan Applications',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         color: const Color(0xFF34BB78),
//                         fontSize: 20,
//                       ),
//                     ),
//                     centerTitle: true,
//                   ),
//                   actions: [
//                     if (_isRefreshing)
//                       const Padding(
//                         padding: EdgeInsets.all(16.0),
//                         child: SizedBox(
//                           width: 20,
//                           height: 20,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             color: const Color(0xFF34BB78),
//                           ),
//                         ),
//                       )
//                     else
//                       IconButton(
//                         icon: const Icon(Icons.history),
//                         color: const Color(0xFF34BB78),
//                         onPressed: _toggleHistory,
//                       ),
//                   ],
//                 ),
//                 SliverPadding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                   sliver: _buildContent(),
//                 ),
//               ],
//             ),
//           ),
//           if (_showHistory) _buildHistoryPanel(),
//         ],
//       ),
//     );
//   }

//   Widget _buildHistoryPanel() {
//     return Positioned(
//       bottom: 0,
//       left: 0,
//       right: 0,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         height: _showHistory ? MediaQuery.of(context).size.height * 0.6 : 0,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.2),
//               blurRadius: 10,
//               spreadRadius: 2,
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Loan History',
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                     ),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.close),
//                     onPressed: _toggleHistory,
//                   ),
//                 ],
//               ),
//             ),
//             const Divider(height: 1),
//             if (_historyLoans.isEmpty)
//               Expanded(
//                 child: Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(
//                         Icons.history_toggle_off,
//                         size: 50,
//                         color: Colors.grey[400],
//                       ),
//                       const SizedBox(height: 16),
//                       Text(
//                         'No loan history available',
//                         style: GoogleFonts.poppins(
//                           color: Colors.grey,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               )
//             else
//               Expanded(
//                 child: ListView.builder(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: _historyLoans.length,
//                   itemBuilder: (context, index) {
//                     final loan = _historyLoans[index];
//                     return _buildHistoryItem(loan);
//                   },
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHistoryItem(Map<String, dynamic> loan) {
//     final formattedDate = _loanService.formatDate(loan['submitted_date']);
//     final status = loan['status'].toString().toLowerCase();
//     final isAccepted = status == 'accepted';
    
//     return Card(
//       margin: const EdgeInsets.only(bottom: 10),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(10),
//       ),
//       elevation: 1,
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   _loanService.formatLoanAmount(loan['loan_amount']),
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: _getStatusColor(status).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     status.toUpperCase(),
//                     style: GoogleFonts.poppins(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                       color: _getStatusColor(status),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(
//               '${isAccepted ? 'Accepted' : 'Rejected'} on $formattedDate',
//               style: GoogleFonts.poppins(
//                 color: Colors.grey[600],
//                 fontSize: 12,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildContent() {
//     if (_isLoading && !_isRefreshing) {
//       return SliverToBoxAdapter(
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.only(top: 100),
//             child: CircularProgressIndicator(
//               color: const Color(0xFF34BB78),
//             ),
//           ),
//         ),
//       );
//     }

//     if (_errorMessage.isNotEmpty) {
//       return SliverToBoxAdapter(
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.only(top: 100),
//             child: Column(
//               children: [
//                 Text(
//                   'Error loading loans',
//                   style: GoogleFonts.poppins(color: Colors.red),
//                 ),
//                 const SizedBox(height: 10),
//                 ElevatedButton(
//                   onPressed: _fetchPendingLoans,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF34BB78),
//                   ),
//                   child: Text(
//                     'Retry',
//                     style: GoogleFonts.poppins(color: Colors.white),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }

//     if (_pendingLoans.isEmpty) {
//       return SliverToBoxAdapter(
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.only(top: 100),
//             child: Column(
//               children: [
//                 Icon(
//                   Icons.credit_card_off,
//                   size: 50,
//                   color: Colors.grey[400],
//                 ),
//                 const SizedBox(height: 16),
//                 Text(
//                   'No pending loan applications',
//                   style: GoogleFonts.poppins(
//                     color: Colors.grey,
//                     fontSize: 16,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }

//     return SliverList(
//       delegate: SliverChildBuilderDelegate(
//         (context, index) => _buildLoanCard(_pendingLoans[index]),
//         childCount: _pendingLoans.length,
//       ),
//     );
//   }

//   Widget _buildLoanCard(Map<String, dynamic> loan) {
//     final statusColor = _getStatusColor(loan['status']);
//     final formattedDate = _loanService.formatDate(loan['submitted_date']);

//     return Card(
//       margin: const EdgeInsets.only(bottom: 15),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       elevation: 0,
//       color: Colors.white,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Loan Amount',
//                   style: GoogleFonts.poppins(
//                     color: Colors.grey[600],
//                     fontSize: 14,
//                   ),
//                 ),
//                 Text(
//                   _loanService.formatLoanAmount(loan['loan_amount']),
//                   style: GoogleFonts.poppins(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.grey[800],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Application Date',
//                   style: GoogleFonts.poppins(
//                     color: Colors.grey[600],
//                     fontSize: 14,
//                   ),
//                 ),
//                 Text(
//                   formattedDate,
//                   style: GoogleFonts.poppins(
//                     fontSize: 14,
//                     color: Colors.grey[800],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Status',
//                   style: GoogleFonts.poppins(
//                     color: Colors.grey[600],
//                     fontSize: 14,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: statusColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(20),
//                     border: Border.all(
//                       color: statusColor.withOpacity(0.3),
//                       width: 1,
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         _getStatusIcon(loan['status']),
//                         size: 14,
//                         color: statusColor,
//                       ),
//                       const SizedBox(width: 6),
//                       Text(
//                         loan['status'].toString().toUpperCase(),
//                         style: GoogleFonts.poppins(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                           color: statusColor,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'accepted':
//         return const Color(0xFF34BB78);
//       case 'pending':
//         return Colors.orange;
//       case 'rejected':
//         return Colors.red;
//       case 'completed':
//         return Colors.blue;
//       case 'confirmed':
//         return const Color(0xFF34BB78);
//       default:
//         return Colors.grey;
//     }
//   }

//   IconData _getStatusIcon(String status) {
//     switch (status.toLowerCase()) {
//       case 'accepted':
//         return Icons.check_circle;
//       case 'pending':
//         return Icons.access_time;
//       case 'rejected':
//         return Icons.cancel;
//       case 'completed':
//         return Icons.verified;
//       case 'confirmed':
//         return Icons.verified_user;
//       default:
//         return Icons.help_outline;
//     }
//   }
// }



import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../services/applicationService.dart';

class RepaymentPage extends StatefulWidget {
  const RepaymentPage({super.key});

  static const Color primaryColor = Color(0xFF34BB78);
  static const Color backgroundColor = Color(0xFFF3F6FD);

  @override
  State<RepaymentPage> createState() => _RepaymentPageState();
}

class _RepaymentPageState extends State<RepaymentPage> {
  final LoanService _loanService = LoanService();
  List<Map<String, dynamic>> _pendingLoans = [];
  List<Map<String, dynamic>> _historyLoans = []; // Changed from _confirmedLoans to _historyLoans
  bool _isLoading = true;
  String _errorMessage = '';
  bool _isRefreshing = false;
  bool _showHistory = false;

  @override
  void initState() {
    super.initState();
    _fetchPendingLoans();
  }

  Future<void> _fetchPendingLoans() async {
    try {
      if (!_isRefreshing) {
        setState(() {
          _isLoading = true;
          _errorMessage = '';
        });
      }

      final loans = await _loanService.fetchPendingLoans();
      
      // Filter loans - pending first, then others for history
      final pendingLoans = loans.where((loan) => 
        loan['status'].toString().toLowerCase() == 'pending').toList();
        
      final historyLoans = loans.where((loan) => 
        loan['status'].toString().toLowerCase() == 'accepted' || 
        loan['status'].toString().toLowerCase() == 'rejected').toList();

      setState(() {
        _pendingLoans = pendingLoans;
        _historyLoans = historyLoans;
        _isLoading = false;
        _isRefreshing = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
        _isRefreshing = false;
      });
    }
  }

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);
    await _fetchPendingLoans();
  }

  void _toggleHistory() {
    setState(() {
      _showHistory = !_showHistory;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RepaymentPage.backgroundColor,
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: _handleRefresh,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverAppBar(
                  expandedHeight: 100,
                  floating: false,
                  pinned: true,
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      'My Loan Applications',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF34BB78),
                        fontSize: 20,
                      ),
                    ),
                    centerTitle: true,
                  ),
                  actions: [
                    if (_isRefreshing)
                      const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: const Color(0xFF34BB78),
                          ),
                        ),
                      )
                    else
                      IconButton(
                        icon: const Icon(Icons.history),
                        color: const Color(0xFF34BB78),
                        onPressed: _toggleHistory,
                      ),
                  ],
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  sliver: _buildContent(),
                ),
              ],
            ),
          ),
          if (_showHistory) _buildHistoryPanel(),
        ],
      ),
    );
  }

  Widget _buildHistoryPanel() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: _showHistory ? MediaQuery.of(context).size.height * 0.6 : 0,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Loan History',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: _toggleHistory,
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            if (_historyLoans.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.history_toggle_off,
                        size: 50,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No loan history available',
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _historyLoans.length,
                  itemBuilder: (context, index) {
                    final loan = _historyLoans[index];
                    return _buildHistoryItem(loan);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Widget _buildHistoryItem(Map<String, dynamic> loan) {
  //   final formattedDate = _loanService.formatDate(loan['submitted_date']);
  //   final status = loan['status'].toString().toLowerCase();
  //   final isAccepted = status == 'accepted';
    
  //   return Card(
  //     margin: const EdgeInsets.only(bottom: 10),
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(10),
  //     ),
  //     elevation: 1,
  //     child: Padding(
  //       padding: const EdgeInsets.all(12),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Text(
  //                 _loanService.formatLoanAmount(loan['loan_amount']),
  //                 style: GoogleFonts.poppins(
  //                   fontWeight: FontWeight.bold,
  //                   fontSize: 16,
  //                 ),
  //               ),
  //               Container(
  //                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  //                 decoration: BoxDecoration(
  //                   color: _getStatusColor(status).withOpacity(0.1),
  //                   borderRadius: BorderRadius.circular(12),
  //                 ),
  //                 child: Text(
  //                   status.toUpperCase(),
  //                   style: GoogleFonts.poppins(
  //                     fontSize: 12,
  //                     fontWeight: FontWeight.w500,
  //                     color: _getStatusColor(status),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //           const SizedBox(height: 8),
  //           Text(
  //             '${isAccepted ? 'Accepted' : 'Rejected'} on $formattedDate',
  //             style: GoogleFonts.poppins(
  //               color: Colors.grey[600],
  //               fontSize: 12,
  //             ),
  //           ),
  //           // Add payment details here for accepted loans
  //           if (isAccepted) ...[
  //             const SizedBox(height: 8),
  //             Text(
  //               'Payment Details:',
  //               style: GoogleFonts.poppins(
  //                 color: Colors.grey[600],
  //                 fontSize: 12,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             Text(
  //               'Vodacom PayNumber: 1435363',
  //               style: GoogleFonts.poppins(
  //                 color: const Color.fromARGB(255, 239, 120, 120),
  //                 fontSize: 12,
  //               ),
  //             ),
  //           ],
  //         ],
  //       ),
  //     ),
  //   );
  // }


  Widget _buildHistoryItem(Map<String, dynamic> loan) {
  final formattedDate = _loanService.formatDate(loan['submitted_date']);
  final status = loan['status'].toString().toLowerCase();
  final isAccepted = status == 'accepted';
  
  return Card(
    margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    elevation: 1,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _loanService.formatLoanAmount(loan['loan_amount']),
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getStatusColor(status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status.toUpperCase(),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: _getStatusColor(status),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${isAccepted ? 'Accepted' : 'Rejected'} on $formattedDate',
            style: GoogleFonts.poppins(
              color: Colors.grey[600],
              fontSize: 12,
            ),
          ),
          if (isAccepted) ...[
            const SizedBox(height: 8),
            Text(
              'Payment Details:',
              style: GoogleFonts.poppins(
                color: Colors.grey[600],
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Vodacom PayNumber: 1435363',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFFE53935),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Builder(  // Wrapped with Builder to get correct context
                  builder: (context) => ElevatedButton(
                    onPressed: () => _showImageSourceDialog(context, loan['id']),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF34BB78),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.upload, size: 14, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(
                          'Upload Receipt',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            if (loan['receipt_url'] != null) ...[
              const SizedBox(height: 8),
              Text(
                'Payment Receipt:',
                style: GoogleFonts.poppins(
                  color: Colors.grey[600],
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: () => _viewReceipt(loan['receipt_url']),
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(loan['receipt_url']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    ),
  );
}

void _showImageSourceDialog(BuildContext context, String loanId) {
  // First check if widget is still mounted
  if (!mounted) return;

  // Use a separate context variable for the dialog
  showDialog(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        title: const Text('Select Image Source'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Color(0xFF34BB78)),
              title: const Text('Take Photo'),
              onTap: () async {
                Navigator.of(dialogContext).pop();
                await _uploadPaymentReceipt(loanId, ImageSource.camera);
              },
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.photo_library, color: Color(0xFF34BB78)),
              title: const Text('Choose from Gallery'),
              onTap: () async {
                Navigator.of(dialogContext).pop();
                await _uploadPaymentReceipt(loanId, ImageSource.gallery);
              },
            ),
          ],
        ),
      );
    },
  );
}

Future<void> _uploadPaymentReceipt(String loanId, ImageSource source) async {
  // Check if widget is still mounted before starting
  if (!mounted) return;

  try {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: source,
      maxWidth: 1000,
      maxHeight: 1000,
      imageQuality: 90,
    );

    if (pickedFile != null && mounted) {
      // Show loading dialog with WillPopScope to prevent accidental dismissal
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => WillPopScope(
          onWillPop: () async => false,
          child: const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF34BB78)),
            ),
          ),
        ),
      );

      // Upload the receipt
      final receiptUrl = await _loanService.uploadReceipt(loanId, pickedFile);
      
      // Ensure we're still mounted before updating state
      if (mounted) {
        // Close loading dialog
        Navigator.of(context).pop();
        
        // Update state
        setState(() {
          final index = _historyLoans.indexWhere((loan) => loan['id'] == loanId);
          if (index != -1) {
            _historyLoans[index]['receipt_url'] = receiptUrl;
          }
        });

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Receipt uploaded successfully!'),
            backgroundColor: Color(0xFF34BB78),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  } catch (e) {
    // Handle errors and ensure dialogs are properly dismissed
    if (mounted) {
      Navigator.of(context).pop(); // Close any open dialogs
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
}

void _viewReceipt(String receiptUrl) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      insetPadding: const EdgeInsets.all(20),
      child: Stack(
        children: [
          InteractiveViewer(
            panEnabled: true,
            minScale: 0.5,
            maxScale: 3.0,
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Image.network(receiptUrl),
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    ),
  );
}









  Widget _buildContent() {
    if (_isLoading && !_isRefreshing) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 100),
            child: CircularProgressIndicator(
              color: const Color(0xFF34BB78),
            ),
          ),
        ),
      );
    }

    if (_errorMessage.isNotEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Column(
              children: [
                Text(
                  'Error loading loans',
                  style: GoogleFonts.poppins(color: Colors.red),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _fetchPendingLoans,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF34BB78),
                  ),
                  child: Text(
                    'Retry',
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (_pendingLoans.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Column(
              children: [
                Icon(
                  Icons.credit_card_off,
                  size: 50,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'No pending loan applications',
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => _buildLoanCard(_pendingLoans[index]),
        childCount: _pendingLoans.length,
      ),
    );
  }

  Widget _buildLoanCard(Map<String, dynamic> loan) {
    final statusColor = _getStatusColor(loan['status']);
    final formattedDate = _loanService.formatDate(loan['submitted_date']);

    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Loan Amount',
                  style: GoogleFonts.poppins(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                Text(
                  _loanService.formatLoanAmount(loan['loan_amount']),
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Application Date',
                  style: GoogleFonts.poppins(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                Text(
                  formattedDate,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Status',
                  style: GoogleFonts.poppins(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: statusColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getStatusIcon(loan['status']),
                        size: 14,
                        color: statusColor,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        loan['status'].toString().toUpperCase(),
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: statusColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return const Color(0xFF34BB78);
      case 'pending':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      case 'completed':
        return Colors.blue;
      case 'confirmed':
        return const Color(0xFF34BB78);
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Icons.check_circle;
      case 'pending':
        return Icons.access_time;
      case 'rejected':
        return Icons.cancel;
      case 'completed':
        return Icons.verified;
      case 'confirmed':
        return Icons.verified_user;
      default:
        return Icons.help_outline;
    }
  }
}