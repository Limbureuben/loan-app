import 'package:flutter/material.dart';

class RepaymentScreen extends StatefulWidget {
  const RepaymentScreen({super.key});

  @override
  State<RepaymentScreen> createState() => _RepaymentScreenState();
}

class _RepaymentScreenState extends State<RepaymentScreen> {
  String selectedStatus = 'Pending';

  List<Map<String, String>> allLoans = [
    {'status': 'Pending', 'loanId': 'LN-001', 'amount': '100,000 TZS'},
    {'status': 'Success', 'loanId': 'LN-002', 'amount': '200,000 TZS'},
    {'status': 'Rejected', 'loanId': 'LN-003', 'amount': '150,000 TZS'},
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> filteredLoans =
        allLoans.where((loan) => loan['status'] == selectedStatus).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Repayments'),
        backgroundColor: const Color(0xFF34BB78),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Top Card - Payment Number
            Card(
              color: const Color(0xFF34BB78),
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: const [
                    Icon(Icons.payment, color: Colors.white, size: 32),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Payment Number: PMT-20250807',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Filter Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['Pending', 'Success', 'Rejected'].map((status) {
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() => selectedStatus = status);
                    },
                    child: Card(
                      color: selectedStatus == status
                          ? const Color(0xFF34BB78)
                          : Colors.grey.shade200,
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: Center(
                          child: Text(
                            status,
                            style: TextStyle(
                              color: selectedStatus == status ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            // Loan List
            Expanded(
              child: ListView.builder(
                itemCount: filteredLoans.length,
                itemBuilder: (context, index) {
                  final loan = filteredLoans[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 2,
                    child: ListTile(
                      leading: const Icon(Icons.credit_card, color: Color(0xFF34BB78)),
                      title: Text('Loan ID: ${loan['loanId']}'),
                      subtitle: Text('Amount: ${loan['amount']}'),
                      trailing: Text(
                        loan['status']!,
                        style: TextStyle(
                          color: loan['status'] == 'Success'
                              ? const Color.fromARGB(255, 91, 188, 143)
                              : loan['status'] == 'Rejected'
                                  ? Colors.red
                                  : Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
