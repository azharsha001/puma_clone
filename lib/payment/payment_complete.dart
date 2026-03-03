import 'package:flutter/material.dart';

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // Go back to the previous screen
          },
        ),
        // No title needed as per image
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Profile Picture
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: const DecorationImage(
                    image: AssetImage(
                        'assets/images/logo2.png'), // Placeholder image
                    fit: BoxFit.contain,
                  ),
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                ),
              ),
              const SizedBox(height: 15),
              // Recipient Name
              const Text(
                'To Puma',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              // Recipient Phone Number
              const Text(
                'Puma India Pvt.Ltd',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 20),
              // Amount
              const Text(
                '₹9,999',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w400, // Lighter than bold
                ),
              ),
              const SizedBox(height: 25),
              // Pay again button
              SizedBox(
                width: 150,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle pay again
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    'Pay again',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              // Completed status
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, color: Colors.green.shade700, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Completed',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.green.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Date and Time
              const Text(
                '12 Nov 2025, 8:58 pm',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),
              // Bank Details Card
              _buildBankDetailsCard(),
              const SizedBox(height: 40),
              // Powered by UPI Logo
              // Image.network(
              //   'https://via.placeholder.com/100x30/FFFFFF/000000?text=POWERED+BY+UPI', // Placeholder for UPI logo
              //   height: 30,
              //   width: 50,
              // ),
              const SizedBox(height: 20),
              // Google Pay Logo
              // Image.network(
              //   'https://via.placeholder.com/100x30/FFFFFF/000000?text=G+Pay', // Placeholder for G Pay logo
              //   height: 20,
              //   width: 80,
              // ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBankDetailsCard() {
    return Card(
      color: Colors.white,
      elevation: 0, // No shadow for the card
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      margin: EdgeInsets.zero, // Remove default card margin
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    // Image.network(
                    //   'https://via.placeholder.com/24', // Placeholder for bank icon
                    //   width: 24,
                    //   height: 24,
                    // ),
                    const SizedBox(width: 10),
                    const Text(
                      'State Bank of India 4458',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              ],
            ),
            const Divider(height: 30, thickness: 0.8),
            _buildDetailRow('UPI transaction ID', '531630027831'),
            const SizedBox(height: 15),
            _buildDetailRow('To: Puma India', 'Google Pay • pumaind@oksbi'),
            const SizedBox(height: 15),
            _buildDetailRow('From: AZHARSHA P N (State Bank of India)', 'Google Pay • azharsha001@okaxis'),
            const SizedBox(height: 15),
            _buildDetailRow('Google transaction ID', 'CiCAgMjQ-M6ucg'),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}