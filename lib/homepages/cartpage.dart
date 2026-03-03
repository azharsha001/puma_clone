import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../payment/shipping_billing.dart';
import '../products/cartprovider.dart';

class CartPage extends StatefulWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final TextEditingController promoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final cartItems = cartProvider.items;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: cartItems.isEmpty
            ? _buildEmptyCart()
            : _buildCartBody(cartProvider, cartItems),
      ),

      // 3. The old BottomNav is removed and replaced with the Checkout button
      bottomNavigationBar: cartItems.isEmpty
          ? null
          : _buildCheckoutButton(context),
    );
  }

  // This is the main scrolling body
  Widget _buildCartBody(CartProvider cartProvider, List<CartItem> cartItems) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 4. Added "CART" header
        const Text(
          'CART',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        // 5. Modified "PRODUCTS" text
        Text(
          '${cartItems.length} PRODUCTS',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 16),

        // 6. Combined promo boxes into one
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              _buildPromoRow(
                icon: Icons.local_shipping_outlined,
                text: 'You earned free shipping!',
              ),
              const SizedBox(height: 12),
              _buildPromoRow(
                icon: Icons.check,
                text:
                    'Extra 25% off on everything* | Singles\' Day | Ends 11th Nov | Auto-applied at checkout | *Exclusions Apply',
              ),
              const SizedBox(height: 12),
              _buildPromoRow(
                icon: Icons.check,
                text: 'Extra 5% off on Online Payments*',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Cart items list
        ...List.generate(cartItems.length, (index) {
          return _buildCartItem(cartItems[index]);
        }),
        const SizedBox(height: 20),

        // Promo code section
        _buildPromoCodeSection(),
        const SizedBox(height: 20),

        // Price summary
        _buildPriceSummary(cartProvider.subtotal),
      ],
    );
  }

  // Helper for the new combined promo box
  Widget _buildPromoRow({required IconData icon, required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
      ],
    );
  }

  // 7. Modified _buildCartItem
  Widget _buildCartItem(CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 8. Larger Image
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              // Simple check to show image or placeholder emoji
              child: item.image.startsWith('http')
                  ? Image.network(
                      item.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.image_not_supported,
                        color: Colors.grey,
                      ),
                    )
                  : Text(item.image, style: const TextStyle(fontSize: 40)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () =>
                          context.read<CartProvider>().removeItem(item),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Color: ${item.color}',
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
                Text(
                  'Size: ${item.size}',
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 9. Updated Quantity Selector
                    Row(
                      children: [
                        _buildQuantityButton(
                          icon: Icons.remove,
                          onTap: () => context
                              .read<CartProvider>()
                              .updateQuantity(item, -1),
                        ),
                        Container(
                          width: 40,
                          height: 32,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border: Border.symmetric(
                              horizontal: BorderSide(color: Colors.grey[300]!),
                            ),
                          ),
                          child: Text(
                            '${item.quantity}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        _buildQuantityButton(
                          icon: Icons.add,
                          onTap: () => context
                              .read<CartProvider>()
                              .updateQuantity(item, 1),
                        ),
                      ],
                    ),
                    Text(
                      '₹${(item.price * item.quantity).toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 10. Updated Quantity Button Style
  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 32,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          // Removed rounded corners to match screenshot
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }

  // 11. Updated Promo Code Section
  Widget _buildPromoCodeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'ADD PROMO CODE',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            Icon(Icons.remove, color: Colors.grey[700]),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: promoController,
                decoration: InputDecoration(
                  hintText: 'PROMO CODE',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: const Text(
                'APPLY',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // (This section was already correct)
  Widget _buildPriceSummary(double subtotal) {
    return Column(
      children: [
        const Divider(thickness: 1),
        _buildPriceRow('SUBTOTAL', subtotal),
        _buildPriceRow('SHIPPING COSTS', 0.00),
        const Divider(thickness: 2),
        _buildPriceRow('GRAND TOTAL', subtotal, isTotal: true),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            '(Price includes GST)',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ),
      ],
    );
  }

  // (This section was already correct)
  Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
            ),
          ),
          Text(
            '₹${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // 12. This is now the bottomNavigationBar
  Widget _buildCheckoutButton(BuildContext context) {
    return Container(
      color: Colors.white, // Add bg color to hide scrolling content
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).padding.bottom + 16, // Safe area padding
      ),
      child: SizedBox(
        width: double.infinity,
        child: // Example "CHECKOUT" button from your cart page
        ElevatedButton(
          onPressed: () {
            // This push a new full-screen route
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ShippingAndBillingScreen(),
              ),
            );
          },
          child: const Text('CHECKOUT', style: TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ),
    );
  }

  // 13. _buildBottomNav and _buildNavItem have been completely removed.

  // --- Empty Cart Widgets (Unchanged) ---
  Widget _buildEmptyCart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'CART',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 15),
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'YOUR SHOPPING CART IS EMPTY.',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 20),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'CUSTOMERS ALSO ORDERED',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              // --- MODIFIED CALLS ---
              _buildRecommendedItem(
                'PUMA Running Cap',
                "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/023792/01/fnd/IND/fmt/png/PUMA-Running-Cap",
                '₹899',
                '',
              ),
              _buildRecommendedItem(
                'PUMA Running Cap',
                "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/024224/02/fnd/IND/fmt/png/PUMA-Running-Cap",
                '₹579',
                '₹999',
                discount: '35% OFF',
              ),
              _buildRecommendedItem(
                'Training Sports\nWater Bottle',
                "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_2000,h_2000/global/053518/01/fnd/IND/fmt/png/Training-Sportstyle-Water-Bottle",
                '₹699',
                '₹999',
                discount: '30% OFF',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendedItem(
    String name,
    String imageUrl,
    String price,
    String oldPrice, {
    String? discount,
  }) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[200], // Fallback color
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl, // <-- Use the new parameter here
                fit: BoxFit.cover, // This makes the image fill the box
                // Show a loading spinner while the image loads
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2.0,
                      color: Colors.black54,
                    ),
                  );
                },
                // Show a placeholder icon if the image fails to load
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.image_not_supported,
                      size: 60,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
          ),
          // --- END OF MODIFICATION ---
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (discount != null) ...[
                const SizedBox(width: 8),
                Text(
                  '($discount)',
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
          if (oldPrice.isNotEmpty)
            Text(
              oldPrice,
              style: const TextStyle(
                fontSize: 14,
                decoration: TextDecoration.lineThrough,
                color: Colors.grey,
              ),
            ),
        ],
      ),
    );
  }
}
