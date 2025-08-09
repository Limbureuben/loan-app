// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import '../../services/notification_service.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// const Color kMainGreen = Color(0xFF34BB78);
// const Color kMainWhite = Colors.white;
// const Color kAdminMessageColor = Color(0xFFF5F5F5);
// const Color kUserMessageColor = Color(0xFF34BB78);

// class NotificationsPage extends StatefulWidget {
//   const NotificationsPage({super.key});

//   @override
//   State<NotificationsPage> createState() => _NotificationsPageState();
// }

// class _NotificationsPageState extends State<NotificationsPage> 
//     with SingleTickerProviderStateMixin {
//   final NotificationService _notificationService = NotificationService();
//   final TextEditingController _messageController = TextEditingController();
//   final ScrollController _scrollController = ScrollController();

//   List<Map<String, dynamic>> _messages = [];
//   bool _isLoading = true;
//   bool _isSending = false;
//   String? _currentUsername;

//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );

//     _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
//     );

//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.1), 
//       end: Offset.zero,
//     ).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
//     );

//     _animationController.forward();
//     _loadCurrentUser().then((_) => _loadMessages());
//   }

//   Future<void> _loadCurrentUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _currentUsername = prefs.getString('username'); // Assuming you store username
//     });
//   }

//   bool _isSentByMe(Map<String, dynamic> msg) {
//     return msg['sender_username'] == _currentUsername;
//   }

//   bool _isFromAdmin(Map<String, dynamic> msg) {
//     return msg['sender_is_staff'] ?? false;
//   }

//   Future<void> _loadMessages() async {
//     setState(() => _isLoading = true);
//     try {
//       final msgs = await _notificationService.fetchNotifications();
//       setState(() => _messages = msgs);
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         if (_scrollController.hasClients) {
//           _scrollController.animateTo(
//             _scrollController.position.maxScrollExtent,
//             duration: const Duration(milliseconds: 300),
//             curve: Curves.easeOut,
//           );
//         }
//       });
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Failed to load messages: $e'),
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   Future<void> _sendMessage() async {
//     final text = _messageController.text.trim();
//     if (text.isEmpty) return;

//     setState(() => _isSending = true);
//     try {
//       final success = await _notificationService.sendMessage(text);
//       if (success) {
//         _messageController.clear();
//         await _loadMessages();
//       } else {
//         throw Exception('Failed to send message');
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error sending message: $e'),
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//     } finally {
//       setState(() => _isSending = false);
//     }
//   }

//   @override
//   void dispose() {
//     _messageController.dispose();
//     _scrollController.dispose();
//     _animationController.dispose();
//     super.dispose();
//   }

//   String _formatDateTime(String dateTimeString) {
//     try {
//       return DateFormat('MMM d, h:mm a').format(DateTime.parse(dateTimeString));
//     } catch (e) {
//       return dateTimeString;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Notifications',
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.w600,
//             fontSize: 22,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: kMainGreen,
//         foregroundColor: kMainWhite,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: _isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : _messages.isEmpty
//                     ? Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(
//                               Icons.forum_outlined,
//                               size: 60,
//                               color: Colors.grey.shade400,
//                             ),
//                             const SizedBox(height: 16),
//                             Text(
//                               'No messages yet',
//                               style: TextStyle(
//                                 color: Colors.grey,
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     : ListView.builder(
//                         controller: _scrollController,
//                         padding: const EdgeInsets.all(16),
//                         itemCount: _messages.length,
//                         itemBuilder: (context, index) {
//                           final msg = _messages[index];
//                           final isSent = _isSentByMe(msg);
//                           final isAdmin = _isFromAdmin(msg);

//                           return Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 8),
//                             child: Row(
//                               mainAxisAlignment: isSent 
//                                   ? MainAxisAlignment.end 
//                                   : MainAxisAlignment.start,
//                               children: [
//                                 Flexible(
//                                   flex: isSent ? 1 : 0,
//                                   child: Container(),
//                                 ),
//                                 Flexible(
//                                   flex: 6,
//                                   child: Column(
//                                     crossAxisAlignment: isSent
//                                         ? CrossAxisAlignment.end
//                                         : CrossAxisAlignment.start,
//                                     children: [
//                                       if (!isSent && isAdmin)
//                                         Padding(
//                                           padding: const EdgeInsets.only(left: 8, bottom: 4),
//                                           child: Text(
//                                             'Admin',
//                                             style: GoogleFonts.poppins(
//                                               fontSize: 12,
//                                               color: Colors.grey.shade600,
//                                             ),
//                                           ),
//                                         ),
//                                       Container(
//                                         decoration: BoxDecoration(
//                                           color: isSent 
//                                               ? kUserMessageColor 
//                                               : kAdminMessageColor,
//                                           borderRadius: BorderRadius.only(
//                                             topLeft: isSent 
//                                                 ? const Radius.circular(16) 
//                                                 : const Radius.circular(4),
//                                             topRight: isSent 
//                                                 ? const Radius.circular(4) 
//                                                 : const Radius.circular(16),
//                                             bottomLeft: const Radius.circular(16),
//                                             bottomRight: const Radius.circular(16),
//                                           ),
//                                           boxShadow: [
//                                             BoxShadow(
//                                               color: Colors.black.withOpacity(0.1),
//                                               blurRadius: 6,
//                                               offset: const Offset(0, 2),
//                                             ),
//                                           ],
//                                         ),
//                                         padding: const EdgeInsets.all(12),
//                                         child: Text(
//                                           msg['message'] ?? '',
//                                           style: GoogleFonts.poppins(
//                                             color: isSent ? kMainWhite : Colors.black87,
//                                           ),
//                                         ),
//                                       ),
//                                       Padding(
//                                         padding: const EdgeInsets.only(top: 4),
//                                         child: Text(
//                                           _formatDateTime(msg['created_at']?.toString() ?? ''),
//                                           style: GoogleFonts.poppins(
//                                             fontSize: 10,
//                                             color: Colors.grey.shade500,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Flexible(
//                                   flex: isSent ? 0 : 1,
//                                   child: Container(),
//                                 ),
//                               ],
//                             ),
//                           );
//                         },
//                       ),
//           ),
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: kMainWhite,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   blurRadius: 10,
//                   offset: const Offset(0, -2),
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _messageController,
//                     decoration: InputDecoration(
//                       hintText: 'Type your message...',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(24),
//                         borderSide: BorderSide.none,
//                       ),
//                       filled: true,
//                       fillColor: kMainGreen.withOpacity(0.15),
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 CircleAvatar(
//                   backgroundColor: kMainGreen,
//                   child: IconButton(
//                     onPressed: _isSending ? null : _sendMessage,
//                     icon: _isSending
//                         ? const CircularProgressIndicator(
//                             color: Colors.white,
//                             strokeWidth: 2,
//                           )
//                         : const Icon(Icons.send, color: kMainWhite),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }







import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../services/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color kMainGreen = Color(0xFF34BB78);
const Color kMainWhite = Colors.white;
const Color kAdminMessageColor = Color(0xFFF5F5F5);
const Color kUserMessageColor = Color(0xFF34BB78);

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage>
    with SingleTickerProviderStateMixin {
  final NotificationService _notificationService = NotificationService();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  List<Map<String, dynamic>> _messages = [];
  bool _isLoading = true;
  bool _isSending = false;
  String? _currentUsername;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
    _loadCurrentUser().then((_) => _loadMessages());
  }

  Future<void> _loadCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _currentUsername = prefs.getString('username'); // Assuming you store username
    });
  }

  bool _isSentByMe(Map<String, dynamic> msg) {
    return msg['sender_username'] == _currentUsername;
  }

  bool _isFromAdmin(Map<String, dynamic> msg) {
    return msg['sender_is_staff'] ?? false;
  }

  Future<void> _loadMessages() async {
    setState(() => _isLoading = true);
    try {
      final msgs = await _notificationService.fetchNotifications();
      setState(() => _messages = msgs);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to load messages: $e'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() => _isSending = true);
    try {
      final success = await _notificationService.sendMessage(text);
      if (success) {
        _messageController.clear();
        await _loadMessages();
      } else {
        throw Exception('Failed to send message');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error sending message: $e'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      setState(() => _isSending = false);
    }
  }

  void _confirmDeleteMessage(int messageId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Message'),
        content: const Text('Are you sure you want to delete this message?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _deleteMessage(messageId);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteMessage(int messageId) async {
    try {
      final success = await _notificationService.deleteNotification(messageId);
      if (success) {
        setState(() {
          _messages.removeWhere((msg) => msg['id'] == messageId);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Message deleted successfully'),
            backgroundColor: kMainGreen,
          ),
        );
      } else {
        throw Exception('Failed to delete message');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error deleting message: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  String _formatDateTime(String dateTimeString) {
    try {
      return DateFormat('MMM d, h:mm a').format(DateTime.parse(dateTimeString));
    } catch (e) {
      return dateTimeString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: kMainGreen,
        foregroundColor: kMainWhite,
      ),
      body: Column(
        children: [
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _messages.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.forum_outlined,
                              size: 60,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No messages yet',
                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(16),
                        itemCount: _messages.length,
                        itemBuilder: (context, index) {
                          final msg = _messages[index];
                          final isSent = _isSentByMe(msg);
                          final isAdmin = _isFromAdmin(msg);

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              mainAxisAlignment:
                                  isSent ? MainAxisAlignment.end : MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (isSent) ...[
                                  IconButton(
                                    icon: const Icon(Icons.delete, size: 20, color: Colors.redAccent),
                                    onPressed: () => _confirmDeleteMessage(msg['id']),
                                    tooltip: 'Delete message',
                                  ),
                                ],
                                Flexible(
                                  flex: 6,
                                  child: Column(
                                    crossAxisAlignment:
                                        isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                                    children: [
                                      if (!isSent && isAdmin)
                                        Padding(
                                          padding: const EdgeInsets.only(left: 8, bottom: 4),
                                          child: Text(
                                            'Admin',
                                            style: GoogleFonts.poppins(
                                              fontSize: 12,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                        ),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: isSent ? kUserMessageColor : kAdminMessageColor,
                                          borderRadius: BorderRadius.only(
                                            topLeft:
                                                isSent ? const Radius.circular(16) : const Radius.circular(4),
                                            topRight:
                                                isSent ? const Radius.circular(4) : const Radius.circular(16),
                                            bottomLeft: const Radius.circular(16),
                                            bottomRight: const Radius.circular(16),
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.1),
                                              blurRadius: 6,
                                              offset: const Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        padding: const EdgeInsets.all(12),
                                        child: Text(
                                          msg['message'] ?? '',
                                          style: GoogleFonts.poppins(
                                            color: isSent ? kMainWhite : Colors.black87,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4),
                                        child: Text(
                                          _formatDateTime(msg['created_at']?.toString() ?? ''),
                                          style: GoogleFonts.poppins(
                                            fontSize: 10,
                                            color: Colors.grey.shade500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (!isSent) ...[
                                  const SizedBox(width: 40),
                                ],
                              ],
                            ),
                          );
                        },
                      ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kMainWhite,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: kMainGreen.withOpacity(0.15),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: kMainGreen,
                  child: IconButton(
                    onPressed: _isSending ? null : _sendMessage,
                    icon: _isSending
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          )
                        : const Icon(Icons.send, color: kMainWhite),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
