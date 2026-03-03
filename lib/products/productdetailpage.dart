import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mypuma/products/wishproviders.dart';
import 'package:provider/provider.dart';

import 'cartprovider.dart';
import 'pumaxfenty.dart';
class Product {
  final String id; // Crucial for wishlist
  final String name;
  final String price;
  final String? originalPrice;
  final String? discount;
  final String category;
  final String? badge;
  final bool isShoes;
  final List<String> imageUrls;
  final List<String> colors;
  final Map<String, String> colorImages; // Maps color name to image URL

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.originalPrice,
    this.discount,
    required this.category,
    this.badge,
    required this.isShoes,
    required this.imageUrls,
    required this.colors,
    required this.colorImages,
  });
}
class ProductDetailPage extends StatefulWidget {
  final Product product;
  const ProductDetailPage({Key? key, required this.product,}) : super(key: key);

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _page = 0;
  int _selectedColorIndex = 0;
  String? _selectedSize;


  final TextEditingController _pincodeController = TextEditingController();

  /// ✅ This holds the currently displayed main image
  String? _currentImage;

  @override
  void initState() {
    super.initState();
    _currentImage = widget.product.imageUrls.isNotEmpty
        ? widget.product.imageUrls.first
        : null;
  }

  @override
  void dispose() {
    _pincodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFav = context.watch<WishlistProvider>().isFavorite(
      widget.product.id,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Image Slider
            SizedBox(
              height: 350,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  PageView.builder(
                    itemCount: widget.product.imageUrls.length,
                    onPageChanged: (i) {
                      if (i < widget.product.imageUrls.length) {
                        setState(() => _page = i);
                      }
                    },
                    itemBuilder: (context, index) {
                      final url = widget.product.imageUrls[index];
                      return Container(
                        color: Colors.grey.shade50,
                        child: Center(
                          child: Image.network(
                            url,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                            errorBuilder: (_, __, ___) => Icon(
                              Icons.directions_run,
                              size: 120,
                              color: Colors.grey.shade400,
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  // ✅ Page Indicator
                  Positioned(
                    bottom: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${_page + 1}/${widget.product.imageUrls.length}',
                        style: const TextStyle(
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

            // ✅ Details Section
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ✅ Color text
                  Text(
                    'Color: ${widget.product.colors[_selectedColorIndex]}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ✅ Color Swatches
                  SizedBox(
                    height: 70,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.product.colors.length,
                      itemBuilder: (context, index) {
                        final colorName = widget.product.colors[index];
                        final selected = index == _selectedColorIndex;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedColorIndex = index;
                              _currentImage =
                                  widget.product.colorImages[colorName];
                            });
                          },
                          child: Container(
                            width: 60,
                            height: 60,
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: selected
                                    ? Colors.black
                                    : Colors.grey.shade300,
                                width: selected ? 2 : 1,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.network(
                                widget.product.colorImages[colorName] ?? "",
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    Container(color: Colors.grey.shade200),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ✅ Product Name
                  Text(
                    widget.product.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ✅ Price Row
                  Row(
                    children: [
                      Text(
                        widget.product.price,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      if (widget.product.discount != null &&
                          widget.product.discount!.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        Text(
                          widget.product.discount!,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.red,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),

                  // ✅ Original Price
                  if (widget.product.originalPrice != null &&
                      widget.product.originalPrice!.isNotEmpty)
                    Text(
                      widget.product.originalPrice!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),

                  const SizedBox(height: 8),

                  // ✅ Wishlist + Share
                  Row(
                    children: [
                      const Text(
                        '(Price includes GST)',
                        style: TextStyle(fontSize: 12),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          context.read<WishlistProvider>().toggleWishlist(widget.product);
                        },
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: Colors.black,
                        ),
                      ),
                      const Icon(Icons.share, color: Colors.black),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ✅ Size button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () => _showSizeSheet(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.black, width: 1.5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero)
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'SIZE',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.keyboard_arrow_down, color: Colors.black),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ✅ Add to Cart
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      // MODIFICATION HERE:
                      onPressed: () {
                        // 1. Check if a size is selected
                        if (_selectedSize == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please select a size first.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        // 2. Add to cart using the provider
                        context.read<CartProvider>().addItem(
                          widget.product,
                          _selectedSize!,
                          _selectedColorIndex,
                        );

                        // 3. Show a confirmation snackbar
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                            Text('${widget.product.name} added to cart!'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero)),
                      child: const Text(
                        'ADD TO CART',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ✅ Shipping & Returns
                  Row(
                    children: [
                      Icon(
                        Icons.local_shipping_outlined,
                        size: 20,
                        color: Colors.grey.shade700,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'This item qualifies for free shipping!',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Icon(Icons.check, size: 20, color: Colors.grey.shade700),
                      const SizedBox(width: 8),
                      const Text(
                        'Free returns on all qualifying orders.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ✅ Pincode Text
                  const Text(
                    'Please enter PIN code to check delivery time',
                    style: TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 12),

                  // ✅ Pincode Field
                  TextField(
                    controller: _pincodeController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'PINCODE',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ✅ Check Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero)),
                      child: const Text(
                        'CHECK',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Size Bottom Sheet
  void _showSizeSheet(BuildContext context) {
    final isShoes = widget.product.isShoes;

    final clothingSizes = ["XS", "S", "M", "L", "XL", "XXL"];
    final shoeSizes = [
      "UK 3",
      "UK 4",
      "UK 5",
      "UK 6",
      "UK 7",
      "UK 8",
      "UK 9",
      "UK 10",
    ];

    final sizes = isShoes ? shoeSizes : clothingSizes;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.45,
          maxChildSize: 0.85,
          minChildSize: 0.30,
          expand: false,
          builder: (_, controller) {
            return Column(
              children: [
                const SizedBox(height: 16),

                // Drag handle
                Container(
                  width: 60,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 20),

                const Text(
                  "CHOOSE YOUR SIZE",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // Sizes List
                Expanded(
                  child: ListView.builder(
                    controller: controller,
                    itemCount: sizes.length,
                    itemBuilder: (_, index) {
                      final sizeText = sizes[index];
                      final isSelected = _selectedSize == sizeText;

                      return ListTile(
                        title: Text(
                          sizeText,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.black : Colors.black87,
                          ),
                        ),
                        trailing: isSelected
                            ? const Icon(Icons.check, color: Colors.black, size: 24)
                            : null,
                        tileColor: isSelected ? Colors.grey.shade200 : Colors.white,
                        onTap: () {
                          setState(() {
                            _selectedSize = sizeText;
                          });
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

}
