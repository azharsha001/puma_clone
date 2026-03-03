import 'package:flutter/material.dart';
import 'package:mypuma/products/productdetailpage.dart';
import 'package:provider/provider.dart';

import 'wishproviders.dart';

/// Simple Product model that matches the data used in this file.
/// If you already have a Product model in your project, remove this
/// and import that model instead.
// Example Product class structure


class Speedcat extends StatefulWidget {
  const Speedcat({Key? key}) : super(key: key);

  @override
  State<Speedcat> createState() => _SpeedcatState();
}

class _SpeedcatState extends State<Speedcat> {
  final List<Product> products = [
    Product(
      id: 'p1',
      name: "Speedcat OG Sneakers",
      price: '₹9,999',
      originalPrice: '',
      colors: ['PUMA Black-PUMA White'],
      category: 'ELEVATED CASUALS',
      badge: 'BEST SELLER',
      colorImages: {
        //Color tile images
        "PUMA Black-PUMA White":
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/01/sv01/fnd/IND/fmt/png/Speedcat-OG-Sneakers", //orange tee,
      },
      imageUrls: [
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/01/sv01/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/01/mod03/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_2000,h_2000/global/398846/01/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_2000,h_2000/global/398846/01/bv/fnd/IND/fmt/png/Speedcat-OG-Sneakers"
      ],
      isShoes: true,
    ),
    Product(
      id: 'p2',
      name: "Speedcat OG Sneakers",
      price: '₹9,999',
      category: 'ELEVATED CASUALS',
      imageUrls: [
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/02/sv01/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/02/mod03/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/02/mod02/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
      ],
      colors: ['For All Time Red-PUMA White'],
      colorImages: {
        "For All Time Red-PUMA White":
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/02/sv01/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
      },
      isShoes: true,
      badge: "BEST SELLER",
    ),
    Product(
      id: 'p3',
      name: "Speedcat OG Sneakers",
      price: '₹9,999',
      category: 'ELEVATED CASUALS',
      isShoes: true,
      imageUrls: [
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/19/sv01/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/19/mod02/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/19/mod01/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/19/fnd/IND/fmt/png/Speedcat-OG-Sneakers"
      ],
      colors: ['Pelé Yellow-PUMA Black'],
      colorImages: {
        "Pelé Yellow-PUMA Black":
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/398846/19/sv01/fnd/IND/fmt/png/Speedcat-OG-Sneakers",
      },
    ),
    Product(
      id: 'p4',
      name: "Scuderia Ferrari HP Speedcat Sneakers",
      price: '₹10,999',
      category: 'ALL',
      isShoes: true,
      badge: "LIMITED EDITION",
      imageUrls: [
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/01/sv01/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/01/mod01/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/01/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/01/bv/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers"
      ],
      colors: ['PUMA Black-Rosso Corsa'],
      colorImages: {
        "PUMA Black-Rosso Corsa":
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/01/sv01/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers",
      },
    ),
    Product(
      id: 'p5',
      name: "Scuderia Ferrari HP Speedcat Sneakers",
      price: '₹10,999',
      category: 'ALL',
      isShoes: true,
      badge: 'LIMITED EDITION',
      imageUrls: [
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/02/sv01/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/02/mod01/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/02/mod02/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/02/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers"
      ],
      colors: ['Rosso Corsa-PUMA Black'],
      colorImages: {
        "Rosso Corsa-PUMA Black":
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/308905/02/sv01/fnd/IND/fmt/png/Scuderia-Ferrari-HP-Speedcat-Sneakers",
      },
    ),
    Product(
      id: 'p6',
      name: "Speedcat Plus Sneakers",
      price: '₹10,999',
      category: 'ELEVATED CASUALS',
      isShoes: true,
      badge: '',
      imageUrls: [
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/02/sv01/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/02/mod03/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/02/mod01/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/02/mod02/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
      ],
      colors: ['PUMA Red-PUMA White'],
      colorImages: {
        "PUMA Red-PUMA White":
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/02/sv01/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
      },
    ),
    Product(
      id: 'p7',
      name: "Speedcat Plus Quilted Sneakers",
      price: '₹10,999',
      category: 'ALL',
      isShoes: true,
      imageUrls: [
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/403429/01/sv01/fnd/IND/fmt/png/Speedcat-Plus-Quilted-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/403429/01/mod01/fnd/IND/fmt/png/Speedcat-Plus-Quilted-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/403429/01/mod02/fnd/IND/fmt/png/Speedcat-Plus-Quilted-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/403429/01/fnd/IND/fmt/png/Speedcat-Plus-Quilted-Sneakers",
      ],
      colors: ['Espresso Brown-Warm White'],
      colorImages: {
        "Espresso Brown-Warm White":
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/403429/01/sv01/fnd/IND/fmt/png/Speedcat-Plus-Quilted-Sneakers",
      },
    ),
    Product(
      id: 'p8',
      name: "Speedcat Plus Sneakers",
      price: '₹10,999',
      category: 'ALL',
      isShoes: true,
      imageUrls: [
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/03/sv01/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/03/mod01/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/03/mod02/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/03/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
      ],
      colors: ['Warm White-PUMA White'],
      colorImages: {
        "Warm White-PUMA White":
        "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_750,h_750/global/402995/03/sv01/fnd/IND/fmt/png/Speedcat-Plus-Sneakers",
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<FilterProvider?>()?.selected ?? 'ALL';
    final filtered = filter == 'ALL'
        ? products
        : products.where((p) => p.category == filter).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).maybePop();
          },
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.tune, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header + filters
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SPEEDCAT',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${filtered.length} PRODUCTS',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: const [
                        Text(
                          'SORT',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(Icons.arrow_upward, size: 16),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildFilterChip(context, 'ALL'),
                    const SizedBox(width: 8),
                    _buildFilterChip(context, 'ELEVATED CASUALS'),
                  ],
                ),
              ],
            ),
          ),

          // Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.66,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final product = filtered[index];
                return _buildProductCard(context, product);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(BuildContext context, String label) {
    final provider = context.watch<FilterProvider?>();
    final selected = provider?.selected == label;
    return GestureDetector(
      onTap: () => context.read<FilterProvider?>()?.select(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.black : Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    final wishlist = context.watch<WishlistProvider?>();
    final isFav = wishlist?.isFavorite(product.id) ?? false;

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ProductDetailPage(product: product,),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(0),
          border: Border.all(color: Colors.grey.shade100),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade100,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image + badge + fav
            Stack(
              children: [
                // Image area
                Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(0),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(0),
                    ),
                    child: _buildProductImage(product),
                  ),
                ),

                // Badge
                if (product.badge != null && product.badge!.isNotEmpty)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: product.badge == 'BEST SELLER'
                            ? const Color(0xFFB8976C)
                            : Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        product.badge!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                // Favorite
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => context
                        .read<WishlistProvider?>()
                        ?.toggleWishlist(product),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        size: 20,
                        color: isFav ? Colors.red : Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  Text("${product.colors.length} Colors"),
                  Icon(Icons.keyboard_arrow_down),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Text(
                    product.price,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // color preview small dots
                ],
              ),
            ),
            if (product.discount != null) ...[
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  product.discount!,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage(Product product) {
    final imageUrl = (product.imageUrls.isNotEmpty)
        ? product.imageUrls[0]
        : null;
    if (imageUrl == null || imageUrl.isEmpty) {
      return Center(
        child: Icon(
          Icons.directions_run,
          size: 72,
          color: Colors.grey.shade400,
        ),
      );
    }

    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      errorBuilder: (context, error, stackTrace) {
        return Center(
          child: Icon(
            Icons.directions_run,
            size: 72,
            color: Colors.grey.shade400,
          ),
        );
      },
    );
  }
}
