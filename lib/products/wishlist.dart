import 'package:flutter/material.dart';
import 'package:mypuma/products/productdetailpage.dart';
import 'package:mypuma/products/wishproviders.dart'; // Make sure this path is correct for WishlistProvider
import 'package:mypuma/products/pumaxfenty.dart'; // Make sure this path is correct for your Product model
import 'package:provider/provider.dart';

import 'cartprovider.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({Key? key}) : super(key: key);



  @override
  Widget build(BuildContext context) {
    final wishlistProvider = context.watch<WishlistProvider>();
    final favoriteProductIds = wishlistProvider.items;

    // Filter out null products if _getProductById returns null for some IDs
    final favoriteProducts = wishlistProvider.items
        .where((product) => product != null)
        .cast<Product>() // Cast to non-nullable Product
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar replacement
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.mail_outline,
                          color: Colors.black,
                        ),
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
            const SizedBox(height: 20), // Spacing below the faux app bar
            // Conditional Content
            Expanded(
              child: favoriteProducts.isEmpty
                  ? _buildEmptyWishlist(context)
                  : _buildWishlistWithProducts(context, favoriteProducts),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget for Wishlist with Products (Image 1) ---
  Widget _buildWishlistWithProducts(
    BuildContext context,
    List<Product> products,
  ) {
    // final Product= products.first; // <-- THIS LINE IS REMOVED

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'WISHLIST',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            '${products.length} PRODUCT${products.length > 1 ? 'S' : ''}', // Added 'S' for plural
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.builder(
            itemCount: products.length,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemBuilder: (context, index) {
              final product = products[index];
              return Column(
                children: [
                  _buildWishlistItem(context, product),
                  if (index < products.length - 1)
                    const Divider(
                      height: 30,
                      thickness: 0.5,
                    ), // Divider between items
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildWishlistItem(BuildContext context, Product product) {
    final cartProvider = context
        .read<
          CartProvider
        >(); // Use read because we're not rebuilding on cart changes here

    // Assume default color and size for wishlist items if not explicitly stored in provider
    // In a real app, wishlist items would store chosen color/size.
    final defaultColorName = product.colors.isNotEmpty
        ? product.colors.first
        : 'N/A';
    final defaultImageUrl =
        product.colorImages[defaultColorName] ??
        (product.imageUrls.isNotEmpty
            ? product.imageUrls.first
            : 'https://via.placeholder.com/100');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    defaultImageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                              : null,
                          strokeWidth: 2,
                          color: Colors.black54,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.image_not_supported,
                      size: 50,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        // More Vert icon (to remove from wishlist)
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.black,
                          ),
                          onPressed: () {
                            // Remove from wishlist
                            context.read<WishlistProvider>().toggleWishlist(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${product.name} removed from wishlist.',
                                ),
                              ),
                            );
                          },
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Color: ${defaultColorName}', // Placeholder color
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                    Text(
                      'Size: Adult', // Placeholder size
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        product.price,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16), // Spacing before the button
          SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton(
              onPressed: () {
                // Add to cart logic
                // For now, we'll use default size/color
                cartProvider.addItem(
                  product,
                  'Adult',
                  product.colors.indexOf(defaultColorName),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${product.name} added to cart!')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                'ADD TO CART',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget for Empty Wishlist (Image 2) ---
  Widget _buildEmptyWishlist(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'WISHLIST',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 40),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'THERE\'S NOTHING HERE YET.',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Check out our newest highlights.',
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
        ),
        const SizedBox(height: 20),
        // Recommended Items Horizontal List
        Expanded(
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildRecommendedItem(
                name: 'PUMA Running Cap',
                imageUrl:
                    'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_500,h_500/global/052911/01/fnd/IND/fmt/png/PUMA-Running-Cap',
                price: '₹899',
                oldPrice: '',
              ),
              _buildRecommendedItem(
                name: 'Quarter Plain Socks Pack of 6',
                imageUrl:
                    'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_500,h_500/global/907934/01/fnd/IND/fmt/png/Quarter-Plain-Socks,-Pack-of-6',
                price: '₹999',
                oldPrice: '', // Image doesn't show old price for this one
              ),
              _buildRecommendedItem(
                name: 'PUMA Running White Cap',
                imageUrl:
                    'https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_500,h_500/global/052911/02/fnd/IND/fmt/png/PUMA-Running-Cap',
                price: '₹579',
                oldPrice: '₹899',
                discount: '35% OFF',
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Helper widget for recommended items (reused from CartPage)
  Widget _buildRecommendedItem({
    required String name,
    required String imageUrl,
    required String price,
    required String oldPrice,
    String? discount,
  }) {
    return Container(
      width: 150, // Slightly smaller width for empty state
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150, // Smaller height for empty state
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2.0,
                      color: Colors.black54,
                    ),
                  );
                },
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
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(
              fontSize: 13, // Smaller font for empty state
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontSize: 15, // Smaller font for empty state
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (discount != null) ...[
                const SizedBox(width: 8),
                Text(
                  '($discount)',
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 11, // Smaller font for empty state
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
                fontSize: 12, // Smaller font for empty state
                decoration: TextDecoration.lineThrough,
                color: Colors.grey,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String label,
    bool isActive, {
    int? badge,
  }) {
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
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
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
