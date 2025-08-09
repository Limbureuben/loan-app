import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animations/animations.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/applicationService.dart';
import 'request_loan.dart';

class ApplicationScreen extends StatefulWidget {
  @override
  _LoanApplicationScreenState createState() => _LoanApplicationScreenState();
}

class _LoanApplicationScreenState extends State<ApplicationScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  String? _selectedAmount;
  File? _passportImage;
  File? _nidaImageFront;
  File? _nidaImageBack;
  bool _isSubmitting = false;

  late AnimationController _slideController;
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  // Predefined loan amounts
  final List<String> _loanAmounts = const [
    '50,000 TZS',
    '100,000 TZS',
    '200,000 TZS',
    '500,000 TZS',
    '1,000,000 TZS',
    '2,000,000 TZS',
    '5,000,000 TZS',
    '10,000,000 TZS',
  ];

  @override
  void initState() {
    super.initState();
    if (mounted) {
      _initAnimations();
      _startAnimations();
    }
  }

  void _initAnimations() {
    _slideController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));
  }

  void _startAnimations() {
    Future.delayed(Duration(milliseconds: 200), () {
      if (mounted) {
        _slideController.forward();
        _fadeController.forward();
        _scaleController.forward();
      }
    });
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source, String imageType) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: source, imageQuality: 85);

      if (picked != null && mounted) {
        setState(() {
          switch (imageType) {
            case 'passport':
              _passportImage = File(picked.path);
              break;
            case 'nida_front':
              _nidaImageFront = File(picked.path);
              break;
            case 'nida_back':
              _nidaImageBack = File(picked.path);
              break;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to pick image: ${e.toString()}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showImageSourceDialog(String imageType) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Select Image Source',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildSourceOption(
                  icon: Icons.camera_alt,
                  label: 'Camera',
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.camera, imageType);
                  },
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: _buildSourceOption(
                  icon: Icons.photo_library,
                  label: 'Gallery',
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.gallery, imageType);
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    ),
  );
}


  Widget _buildSourceOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.green[50],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.green[200]!),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF34BB78), size: 30),
            SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                color: const Color(0xFF34BB78),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitLoanApplication() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_selectedAmount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please select a loan amount"),
          backgroundColor: Colors.red[600],
        ),
      );
      return;
    }
    
    if (_passportImage == null || _nidaImageFront == null || _nidaImageBack == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please upload all required documents (passport and both sides of NIDA)"),
          backgroundColor: Colors.red[600],
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final success = await LoanService.submitLoanApplication(
        amount: _selectedAmount!.replaceAll(',', '').replaceAll(' TZS', ''),
        passportImage: _passportImage!,
        nidaImageFront: _nidaImageFront!,
        nidaImageBack: _nidaImageBack!,
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 8),
                Text("Loan application submitted successfully!"),
              ],
            ),
            backgroundColor: const Color(0xFF34BB78),
            duration: Duration(seconds: 3),
          ),
        );
        _resetForm();
      } else {
        throw Exception("Submission failed - server returned false");
      }
    } catch (e) {
      debugPrint("Loan submission error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to submit application: ${e.toString()}"),
          backgroundColor: Colors.red[600],
          duration: Duration(seconds: 3),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

    static const Color mainColor = Color(0xFF34BB78);
    static const Color lightGreen = Color(0xFFE8F5E8);


  void _confirmSubmission() {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: lightGreen, // Using your light green
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.assignment_turned_in_rounded,
                size: 36,
                color: mainColor, // Using your main green
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Confirm Submission",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 12),
            Text(
              "Are you sure you want to submit this loan application?",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
                height: 1.4,
              ),
            ),
            SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _submitLoanApplication();
                    },
                    child: Text(
                      "Submit",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainColor, // Using your main green
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

void _resetForm() {
  final messenger = ScaffoldMessenger.of(context);
  
  if (_formKey.currentState != null) {
    _formKey.currentState!.reset();
  }
  
  setState(() {
    _selectedAmount = null;
    _passportImage = null;
    _nidaImageFront = null;
    _nidaImageBack = null;
  });
  
  messenger.showSnackBar(
    SnackBar(
      content: Text('Form has been reset successfully'),
      backgroundColor: mainColor, // Using your main green
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      duration: Duration(seconds: 2),
      action: SnackBarAction(
        label: 'OK',
        textColor: Colors.white,
        onPressed: () => messenger.hideCurrentSnackBar(),
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: const Color(0xFF34BB78),
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pushReplacement(
                  context, 
                  MaterialPageRoute(builder: (context) => LoanSelectionPage())
                );
              }
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Loan Application',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [const Color(0xFF34BB78), const Color(0xFF34BB78)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -20,
                      top: 20,
                      child: Icon(
                        Icons.account_balance,
                        size: 100,
                        color: Colors.white.withOpacity(0.1),
                    ),
                    )
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildWelcomeCard(),
                        SizedBox(height: 25),
                        _buildAmountSection(),
                        SizedBox(height: 25),
                        _buildDocumentSection(),
                        SizedBox(height: 30),
                        _buildSubmitButton(),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue[50]!, Colors.green[50]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF34BB78).withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.green[100],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.monetization_on,
                color: const Color(0xFF34BB78),
                size: 30,
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Loan Application',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  Text(
                    'Get approved in minutes with our fast process',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountSection() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.payments, color: const Color(0xFF34BB78), size: 24),
              SizedBox(width: 10),
              Text(
                'Loan Amount',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          DropdownButtonFormField<String>(
            value: _selectedAmount,
            decoration: InputDecoration(
              hintText: 'Select loan amount',
              filled: true,
              fillColor: Colors.green[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: Colors.green[200]!, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: const Color(0xFF34BB78), width: 2),
              ),
              prefixIcon: Icon(Icons.account_balance_wallet, color: const Color(0xFF34BB78)),
            ),
            items: _loanAmounts.map((amount) {
              return DropdownMenuItem(
                value: amount,
                child: Text(
                  amount,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                ),
              );
            }).toList(),
            onChanged: (value) => setState(() => _selectedAmount = value),
            validator: (value) => value == null ? 'Please select a loan amount' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentSection() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.description, color: const Color(0xFF34BB78), size: 24),
              SizedBox(width: 10),
              Text(
                'Required Documents',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(
            'All documents are required for verification',
            style: GoogleFonts.poppins(
              color: (_passportImage == null || _nidaImageFront == null || _nidaImageBack == null)
                  ? Colors.red
                  : const Color(0xFF34BB78),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 15),
          Container(
            width: double.infinity,
            child: _buildImageUploadCard(
              'Passport Photo', 
              _passportImage, 
              'passport', 
              Icons.person
            ),
          ),
          SizedBox(height: 15),
          Container(
            width: double.infinity,
            child: _buildImageUploadCard(
              'NIDA Front Side', 
              _nidaImageFront, 
              'nida_front', 
              Icons.credit_card
            ),
          ),
          SizedBox(height: 15),
          Container(
            width: double.infinity,
            child: _buildImageUploadCard(
              'NIDA Back Side', 
              _nidaImageBack, 
              'nida_back', 
              Icons.credit_card
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildImageUploadCard(
    String title, 
    File? image, 
    String imageType, 
    IconData icon
  ) {
    return GestureDetector(
      onTap: () => _showImageSourceDialog(imageType),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: 120,
        decoration: BoxDecoration(
          color: image != null ? Colors.green[50] : Colors.grey[50],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: image != null ? Colors.green[300]! : Colors.grey[300]!,
            width: 2,
          ),
          boxShadow: image != null ? [
            BoxShadow(
              color: const Color(0xFF34BB78).withOpacity(0.1),
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ] : null,
        ),
        child: image == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: const Color(0xFF34BB78), size: 30),
                  SizedBox(height: 8),
                  Text(
                    'Upload $title',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF34BB78),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Tap to select',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              )
            : Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: Image.file(
                      image,
                      width: double.infinity,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF34BB78),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        title,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF34BB78),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: _isSubmitting ? 0 : 5,
          shadowColor: const Color(0xFF34BB78).withOpacity(0.3),
        ),
        onPressed: _isSubmitting ? null : _confirmSubmission,
        child: _isSubmitting
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  ),
                  SizedBox(width: 15),
                  Text(
                    'Submitting...',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.send, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    'Submit Application',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}




// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:animations/animations.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../services/applicationService.dart';
// import 'request_loan.dart';

// class ApplicationScreen extends StatefulWidget {
//   @override
//   _LoanApplicationScreenState createState() => _LoanApplicationScreenState();
// }

// class _LoanApplicationScreenState extends State<ApplicationScreen>
//     with TickerProviderStateMixin {
//   final _formKey = GlobalKey<FormState>();
//   String? _selectedAmount;
//   File? _passportImage;
//   File? _nidaImageFront;
//   File? _nidaImageBack;
//   bool _isSubmitting = false;

//   late AnimationController _slideController;
//   late AnimationController _fadeController;
//   late AnimationController _scaleController;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _fadeAnimation;
//   late Animation<double> _scaleAnimation;

//   // Predefined loan amounts
//   final List<String> _loanAmounts = [
//     '50,000 TZS',
//     '100,000 TZS',
//     '200,000 TZS',
//     '500,000 TZS',
//     '1,000,000 TZS',
//     '2,000,000 TZS',
//     '5,000,000 TZS',
//     '10,000,000 TZS',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _initAnimations();
//     _startAnimations();
//   }

//   void _initAnimations() {
//     _slideController = AnimationController(
//       duration: Duration(milliseconds: 800),
//       vsync: this,
//     );
//     _fadeController = AnimationController(
//       duration: Duration(milliseconds: 1000),
//       vsync: this,
//     );
//     _scaleController = AnimationController(
//       duration: Duration(milliseconds: 600),
//       vsync: this,
//     );

//     _slideAnimation = Tween<Offset>(
//       begin: Offset(0, 0.3),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _slideController,
//       curve: Curves.easeOutCubic,
//     ));

//     _fadeAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _fadeController,
//       curve: Curves.easeIn,
//     ));

//     _scaleAnimation = Tween<double>(
//       begin: 0.8,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _scaleController,
//       curve: Curves.elasticOut,
//     ));
//   }

//   void _startAnimations() {
//     Future.delayed(Duration(milliseconds: 200), () {
//       _slideController.forward();
//       _fadeController.forward();
//       _scaleController.forward();
//     });
//   }

//   @override
//   void dispose() {
//     _slideController.dispose();
//     _fadeController.dispose();
//     _scaleController.dispose();
//     super.dispose();
//   }


//   void _showImageSourceDialog(bool isPassport) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder: (context) => Container(
//         padding: EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             SizedBox(height: 20),
//             Text(
//               'Select Image Source',
//               style: GoogleFonts.poppins(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             SizedBox(height: 20),
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildSourceOption(
//                     icon: Icons.camera_alt,
//                     label: 'Camera',
//                     onTap: () {
//                       Navigator.pop(context);
//                       _pickImage(ImageSource.camera, imageType);
//                     },
//                   ),
//                 ),
//                 SizedBox(width: 15),
//                 Expanded(
//                   child: _buildSourceOption(
//                     icon: Icons.photo_library,
//                     label: 'Gallery',
//                     onTap: () {
//                       Navigator.pop(context);
//                       _pickImage(ImageSource.gallery, imageType);
//                     },
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSourceOption({
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: EdgeInsets.symmetric(vertical: 20),
//         decoration: BoxDecoration(
//           color: Colors.green[50],
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(color: Colors.green[200]!),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, color: Colors.green[700], size: 30),
//             SizedBox(height: 8),
//             Text(
//               label,
//               style: GoogleFonts.poppins(
//                 color: Colors.green[700],
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }



  

//   Future<void> _submitLoanApplication() async {
//   if (!_formKey.currentState!.validate()) return;
//   if (_selectedAmount == null) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text("Please select a loan amount"),
//         backgroundColor: Colors.red[600],
//       ),
//     );
//     return;
//   }
//   if (_passportImage == null || _nidaImageFront == null || _nidaImageBack == null) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text("Please upload both passport and NIDA images"),
//         backgroundColor: Colors.red[600],
//       ),
//     );
//     return;
//   }

//   setState(() => _isSubmitting = true);

//   try {
//     final success = await LoanService.submitLoanApplication(
//       amount: _selectedAmount!.replaceAll(',', '').replaceAll(' TZS', ''),
//       passportImage: _passportImage!,
//       nidaImageFront: _nidaImageFront!,
//       nidaImageBack: _nidaImageBack!,
//     );

//     if (success) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Row(
//             children: [
//               Icon(Icons.check_circle, color: Colors.white),
//               SizedBox(width: 8),
//               Text("Loan application submitted successfully!"),
//             ],
//           ),
//           backgroundColor: Colors.green[600],
//         ),
//       );
//       _resetForm();
//     } else {
//       throw Exception("Submission failed");
//     }
//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text("Failed to submit application. Please try again."),
//         backgroundColor: Colors.red[600],
//       ),
//     );
//   } finally {
//     setState(() => _isSubmitting = false);
//   }
// }



// void _confirmSubmission() {
//   showDialog(
//     context: context,
//     builder: (context) => AlertDialog(
//       title: Text("Confirm Submission"),
//       content: Text("Are you sure you want to submit this loan application?"),
//       actions: [
//         TextButton(
//           onPressed: () => Navigator.pop(context),
//           child: Text("Cancel"),
//         ),
//         ElevatedButton(
//           onPressed: () {
//             Navigator.pop(context);
//             _submitLoanApplication();
//           },
//           child: Text("Submit"),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.green,
//           ),
//         ),
//       ],
//     ),
//   );
// }






//   void _resetForm() {
//     setState(() {
//       _selectedAmount = null;
//       _passportImage = null;
//       _nidaImageFront = null;
//       _nidaImageBack = null;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             expandedHeight: 120,
//             floating: false,
//             pinned: true,
//             elevation: 0,
//             backgroundColor: Colors.green[700],
//             leading: IconButton(
//               icon: Icon(Icons.arrow_back, color: Colors.white),
//               onPressed: () {
//                 Navigator.pushReplacement(context, MaterialPageRoute(builder:(context) => LoanSelectionPage()));
//               }
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               title: Text(
//                 'Loan Application',
//                 style: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                 ),
//               ),
//               background: Container(
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     colors: [Colors.green[700]!, Colors.green[600]!],
//                   ),
//                 ),
//                 child: Stack(
//                   children: [
//                     Positioned(
//                       right: -20,
//                       top: 20,
//                       child: Icon(
//                         Icons.account_balance,
//                         size: 100,
//                         color: Colors.white.withOpacity(0.1),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           SliverToBoxAdapter(
//             child: FadeTransition(
//               opacity: _fadeAnimation,
//               child: SlideTransition(
//                 position: _slideAnimation,
//                 child: Padding(
//                   padding: const EdgeInsets.all(20.0),
//                   child: Form(
//                     key: _formKey,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _buildWelcomeCard(),
//                         SizedBox(height: 25),
//                         _buildAmountSection(),
//                         SizedBox(height: 25),
//                         _buildDocumentSection(),
//                         SizedBox(height: 30),
//                         _buildSubmitButton(),
//                         SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildWelcomeCard() {
//     return ScaleTransition(
//       scale: _scaleAnimation,
//       child: Container(
//         padding: EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.blue[50]!, Colors.green[50]!],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(20),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.green.withOpacity(0.1),
//               blurRadius: 10,
//               offset: Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: EdgeInsets.all(15),
//               decoration: BoxDecoration(
//                 color: Colors.green[100],
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.monetization_on,
//                 color: Colors.green[700],
//                 size: 30,
//               ),
//             ),
//             SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Quick Loan Application',
//                     style: GoogleFonts.poppins(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.grey[800],
//                     ),
//                   ),
//                   Text(
//                     'Get approved in minutes with our fast process',
//                     style: GoogleFonts.poppins(
//                       fontSize: 13,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildAmountSection() {
//     return Container(
//       padding: EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.payments, color: Colors.green[700], size: 24),
//               SizedBox(width: 10),
//               Text(
//                 'Loan Amount',
//                 style: GoogleFonts.poppins(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.grey[800],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 15),
//           DropdownButtonFormField<String>(
//             value: _selectedAmount,
//             decoration: InputDecoration(
//               hintText: 'Select loan amount',
//               filled: true,
//               fillColor: Colors.green[50],
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(15),
//                 borderSide: BorderSide.none,
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(15),
//                 borderSide: BorderSide(color: Colors.green[200]!, width: 1),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(15),
//                 borderSide: BorderSide(color: Colors.green[700]!, width: 2),
//               ),
//               prefixIcon: Icon(Icons.account_balance_wallet, color: Colors.green[700]),
//             ),
//             items: _loanAmounts.map((amount) {
//               return DropdownMenuItem(
//                 value: amount,
//                 child: Text(
//                   amount,
//                   style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
//                 ),
//               );
//             }).toList(),
//             onChanged: (value) => setState(() => _selectedAmount = value),
//             validator: (value) => value == null ? 'Please select a loan amount' : null,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDocumentSection() {
//     return Container(
//       padding: EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.description, color: Colors.green[700], size: 24),
//               SizedBox(width: 10),
//               Text(
//                 'Required Documents',
//                 style: GoogleFonts.poppins(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.grey[800],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 20),

//           SizedBox(
//             width: double.infinity,
//             child: _buildImageUploadCard('Passport Picture', _passportImage, true, Icons.person),
//           ),
//           // _buildImageUploadCard('Passport Picture', _passportImage, true, Icons.person),
//           SizedBox(height: 15),
//           SizedBox(
//             width: double.infinity,
//             child: _buildImageUploadCard('NIDA Picture', _nidaImageFront, false, Icons.credit_card),
//           ),

//           SizedBox(height: 20),

//           SizedBox(
//             width: double.infinity,
//             child: _buildImageUploadCard('NIDA Backside', _nidaImageBack, false, Icons.credit_card)
//           )
//         ],
//       ),
//     );
//   }

//   Widget _buildImageUploadCard(String title, File? image, bool isPassport, IconData icon) {
//     return GestureDetector(
//       onTap: () => _showImageSourceDialog(isPassport),
//       child: AnimatedContainer(
//         duration: Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//         height: 120,
//         decoration: BoxDecoration(
//           color: image != null ? Colors.green[50] : Colors.grey[50],
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(
//             color: image != null ? Colors.green[300]! : Colors.grey[300]!,
//             width: 2,
//           ),
//           boxShadow: image != null ? [
//             BoxShadow(
//               color: Colors.green.withOpacity(0.1),
//               blurRadius: 5,
//               offset: Offset(0, 3),
//             ),
//           ] : null,
//         ),
//         child: image == null
//             ? Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(icon, color: Colors.green[600], size: 30),
//                   SizedBox(height: 8),
//                   Text(
//                     'Upload $title',
//                     style: GoogleFonts.poppins(
//                       color: Colors.green[700],
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   Text(
//                     'Tap to select',
//                     style: GoogleFonts.poppins(
//                       color: Colors.grey[600],
//                       fontSize: 12,
//                     ),
//                   ),
//                 ],
//               )
//             : Stack(
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(13),
//                     child: Image.file(
//                       image,
//                       width: double.infinity,
//                       height: 120,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     top: 8,
//                     right: 8,
//                     child: Container(
//                       padding: EdgeInsets.all(4),
//                       decoration: BoxDecoration(
//                         color: Colors.green[600],
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(
//                         Icons.check,
//                         color: Colors.white,
//                         size: 16,
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 8,
//                     left: 8,
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: Colors.black54,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text(
//                         title,
//                         style: GoogleFonts.poppins(
//                           color: Colors.white,
//                           fontSize: 12,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }

//   Widget _buildSubmitButton() {
//     return AnimatedContainer(
//       duration: Duration(milliseconds: 300),
//       width: double.infinity,
//       height: 55,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.green[700],
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(15),
//           ),
//           elevation: _isSubmitting ? 0 : 5,
//           shadowColor: Colors.green.withOpacity(0.3),
//         ),
//         onPressed: _isSubmitting ? null : _confirmSubmission,
//         child: _isSubmitting
//             ? Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   SizedBox(
//                     width: 20,
//                     height: 20,
//                     child: CircularProgressIndicator(
//                       color: Colors.white,
//                       strokeWidth: 2,
//                     ),
//                   ),
//                   SizedBox(width: 15),
//                   Text(
//                     'Submitting...',
//                     style: GoogleFonts.poppins(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ],
//               )
//             : Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.send, color: Colors.white),
//                   SizedBox(width: 10),
//                   Text(
//                     'Submit Application',
//                     style: GoogleFonts.poppins(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }
// }