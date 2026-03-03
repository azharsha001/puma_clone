import 'package:flutter/material.dart';
import 'package:mypuma/payment/payment.dart';

class ShippingAndBillingScreen extends StatefulWidget {
  const ShippingAndBillingScreen({super.key});

  @override
  _ShippingAndBillingScreenState createState() =>
      _ShippingAndBillingScreenState();
}

class _ShippingAndBillingScreenState extends State<ShippingAndBillingScreen> {
  bool _sameAsShippingAddress = true;
  bool _sendSmsUpdates = false;
  String _shippingService = 'Standard';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            // Handle back button press
          },
        ),
        title: const Text(
          'SHIPPING AND BILLING',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black),
            onPressed: () {
              // Handle close button press
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(
                    'SHIPPING ADDRESS',
                    hasCheckmark: true,
                    showEditIcon: true,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Azharsha Pn\nPallathukadavil House,\nThuravumkara ,\nKanjoor, KL 683575\nIndia\n+919747009860\nazharsha911@gmail.com',
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 30),
                  _buildSectionHeader('BILLING ADDRESS', hasCheckmark: true),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Checkbox(
                        value: _sameAsShippingAddress,
                        onChanged: (bool? value) {
                          setState(() {
                            _sameAsShippingAddress = value!;
                          });
                        },
                        activeColor: Colors.black,
                      ),
                      const Text('Same as shipping address'),
                    ],
                  ),
                  const SizedBox(height: 30),
                  _buildSectionHeader('SHIPPING SERVICE'),
                  const SizedBox(height: 10),
                  _buildShippingServiceOption(
                      'Standard', '₹0.00', _shippingService == 'Standard'),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Checkbox(
                        value: _sendSmsUpdates,
                        onChanged: (bool? value) {
                          setState(() {
                            _sendSmsUpdates = value!;
                          });
                        },
                        activeColor: Colors.black,
                      ),
                      const Text('Please send me SMS shipping updates about\nmy order.'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          _buildContinueButton(),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
      String title, {
        bool hasCheckmark = false,
        bool showEditIcon = false,
      }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (hasCheckmark) const SizedBox(width: 8),
                if (hasCheckmark)
                  const Icon(Icons.check_circle, color: Colors.green, size: 18),
              ],
            ),
            if (showEditIcon)
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.black),
                onPressed: () {
                  // Handle edit icon press
                },
              ),
          ],
        ),
        const Divider(height: 20, thickness: 1),
      ],
    );
  }

  Widget _buildShippingServiceOption(
      String title, String price, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _shippingService = title;
        });
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Row(
            children: [
              Text(price),
              Radio<String>(
                value: title,
                groupValue: _shippingService,
                onChanged: (String? value) {
                  setState(() {
                    _shippingService = value!;
                  });
                },
                activeColor: Colors.black,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
            return PaymentScreen();
          }));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black, // Background color
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        child: const Text(
          'CONTINUE',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}