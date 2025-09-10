// medicine_detail_page.dart

import 'package:doseup/provider/cart_wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:doseup/config/theme.dart';
import 'package:doseup/features/user_auth/cart/cart.dart';
import 'package:doseup/features/user_auth/wishlist/wishlist.dart';
import 'package:provider/provider.dart';

class MedicineDetailPage extends StatefulWidget {
  final Map<String, dynamic> medicine; // Explicitly define the type of the map

  const MedicineDetailPage({Key? key, required this.medicine}) : super(key: key);

  @override
  State<MedicineDetailPage> createState() => _MedicineDetailPageState();
}

class _MedicineDetailPageState extends State<MedicineDetailPage> {
  int quantity = 1;
  bool isInWishlist = false;

  @override
  void initState() {
    super.initState();
    _checkWishlistStatus();
  }

  void _checkWishlistStatus() {
    setState(() {
      isInWishlist = WishlistPage.wishlist.any((item) =>
      item['name'] == widget.medicine['name']);
    });
  }

  void _toggleWishlist() {
    setState(() {
      if (isInWishlist) {
        WishlistPage.wishlist.removeWhere((item) =>
        item['name'] == widget.medicine['name']);
      } else {
        WishlistPage.wishlist.add(Map.from(widget.medicine));
      }
      isInWishlist = !isInWishlist;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isInWishlist ? 'Added to wishlist' : 'Removed from wishlist'),
        backgroundColor: isInWishlist ? AppTheme.accentGreen : AppTheme.errorRed,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _addToCart() {
    final medicineMap = Map<String, dynamic>.from(widget.medicine); // Ensure the type is Map<String, dynamic>
    final cartProvider = Provider.of<CartWishlistProvider>(context, listen: false);

    // Add the selected item to the cart using the provider's method
    cartProvider.addToCart(medicineMap, quantity);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $quantity item(s) to cart'),
        backgroundColor: AppTheme.accentGreen,
        duration: const Duration(seconds: 1),
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CartPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Safely handle possible null values in the medicine map
    String name = widget.medicine['name'] ?? 'Unnamed Medicine';
    String image = widget.medicine['image'] ?? 'assets/default_image.png';
    String description = widget.medicine['description'] ?? 'No description available';
    String manufacturer = widget.medicine['manufacturer'] ?? 'Unknown Manufacturer';
    String dosage = widget.medicine['dosage'] ?? 'N/A';
    String timing = widget.medicine['timing'] ?? 'N/A';
    double price = double.tryParse(widget.medicine['price']?.substring(1) ?? '0') ?? 0.0;
    String originalPrice = widget.medicine['originalPrice'] ?? '₹0.00';

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        title: Text(
          name,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontFamily: 'Merienda',
            color: AppTheme.textDark,
          ),
        ),
        actions: [
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 8),
            icon: Icon(
              isInWishlist ? Icons.favorite : Icons.favorite_border,
              color: AppTheme.errorRed,
            ),
            onPressed: _toggleWishlist,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.neutralGray.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                child: Image.asset(
                  image, // Use the default image if the medicine's image is null
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: AppTheme.primaryBlue,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '₹${price.toStringAsFixed(2)}',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: AppTheme.primaryBlue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            originalPrice,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.neutralGray,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: AppTheme.primaryBlue.withOpacity(0.1),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.medication,
                                color: AppTheme.primaryBlue,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Dosage: $dosage',
                                style: theme.textTheme.bodyLarge,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                color: AppTheme.primaryBlue,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Timing: $timing',
                                  style: theme.textTheme.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Description',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.textDark,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.neutralGray,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: () {
                          setState(() {
                            if (quantity > 1) quantity--;
                          });
                        },
                      ),
                      Text(
                        '$quantity',
                        style: theme.textTheme.headlineMedium,
                      ),
                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: _addToCart,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryBlue,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Add to Cart - ₹${(price * quantity).toStringAsFixed(2)}',
              style: theme.textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}