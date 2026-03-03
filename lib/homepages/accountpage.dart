import 'package:flutter/material.dart';
import 'package:mypuma/products/wishproviders.dart'; // Make sure this path is correct for your WishlistProvider
import 'package:provider/provider.dart';

import '../products/cartprovider.dart';
import '../products/wishlist.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Watch the WishlistProvider to get the current count of favorite items
    final wishlistProvider = context.watch<WishlistProvider>();
    final wishlistCount = wishlistProvider.items.length;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar/Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'ACCOUNT',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Row(
                    children: [
                      // Inbox Icon
                      IconButton(
                        icon: const Icon(Icons.mail_outline, color: Colors.black),
                        onPressed: () {
                          // TODO: Handle inbox tap
                        },
                      ),
                      const Text(
                        'INBOX',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Profile Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  // Profile Picture Placeholder
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.grey[800], // Dark grey for "AP" background
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'AP',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Hello, Azharsha',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              'MY PROFILE',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[700],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios,
                                size: 14, color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Menu Items List
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero, // Remove default padding
                children: [
                  _buildAccountMenuItem(
                    icon: Icons.inventory_2_outlined,
                    label: 'Orders',
                    onTap: () {
                      // TODO: Navigate to Orders page
                    },
                  ),
                  _buildAccountMenuItem(
                    icon: Icons.favorite_border,
                    label: 'Wishlist ($wishlistCount)',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const WishlistPage()),
                      );
                    },
                  ),
                  _buildAccountMenuItem(
                    icon: Icons.bookmark_border,
                    label: 'Story Bookmarks',
                    onTap: () {
                      // TODO: Navigate to Story Bookmarks page
                    },
                  ),
                  _buildAccountMenuItem(
                    icon: Icons.help_outline,
                    label: 'Help',
                    onTap: () {
                      // TODO: Navigate to Help page
                    },
                  ),
                  _buildAccountMenuItem(
                    icon: Icons.settings_outlined,
                    label: 'Settings',
                    onTap: () {
                      // TODO: Navigate to Settings page
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for drawing each menu item
  Widget _buildAccountMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.black, size: 28),
          title: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          trailing: const Icon(Icons.arrow_forward_ios,
              size: 18, color: Colors.black54),
          onTap: onTap,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        ),
        Divider(
            height: 1,
            thickness: 0.5,
            color: Colors.grey[300],
            indent: 20,
            endIndent: 20),
      ],
    );
  }

  // 3. Re-implement the bottom navigation bar (since the image shows it)
  Widget _buildBottomNav(BuildContext context) {
    // You'll need to get the cart item count here if you want the badge
    // For now, I'll hardcode 0 or you can pass it from parent.
    // Or, you can make the whole AccountPage a StatefulWidget and watch CartProvider.
    final cartItemCount = context.watch<CartProvider>().items.length; // Assuming CartProvider is available

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home_outlined, 'HOME', false),
          _buildNavItem(Icons.calendar_today_outlined, 'LAUNCHES', false),
          _buildNavItem(Icons.search, 'SHOP', false),
          _buildNavItem(Icons.shopping_cart, 'CART', false, badge: cartItemCount), // Updated to use cartItemCount
          _buildNavItem(Icons.person_outline, 'ACCOUNT', true), // This page is active
        ],
      ),
    );
  }

  // 4. Helper for bottom navigation items
  Widget _buildNavItem(IconData icon, String label, bool isActive, {int? badge}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isActive ? Colors.black : Colors.grey,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: isActive ? Colors.black : Colors.grey,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
          if (badge != null && badge > 0)
            Positioned(
              right: -8,
              top: -4,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(
                  minWidth: 18,
                  minHeight: 18,
                ),
                child: Text(
                  '$badge',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}