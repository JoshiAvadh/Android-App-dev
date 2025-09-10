// cart.dart

import 'package:doseup/provider/cart_wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:doseup/features/user_auth/home/home.dart';
import 'package:doseup/features/user_auth/wishlist/wishlist.dart';
import 'package:doseup/features/user_auth/profile/profile.dart';
import 'package:doseup/features/user_auth/category/category.dart';
import 'package:doseup/config/theme.dart';

class CartPage extends StatefulWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int _selectedIndex = 3;

  double get totalAmount {
    final cart = Provider.of<CartWishlistProvider>(context).cart;  // Use provider's cart

    return cart.fold(0.0, (sum, item) {
      double price = 0.0;
      if (item['medicine']['price'] is String) {
        String priceStr = item['medicine']['price'].toString().replaceAll('₹', '');
        price = double.tryParse(priceStr) ?? 0.0;
      } else {
        price = double.tryParse(item['medicine']['price'].toString()) ?? 0.0;
      }
      int quantity = item['quantity'] ?? 1;
      return sum + (price * quantity);
    });
  }

  void _updateQuantity(int index, int newQuantity) {
    final cart = Provider.of<CartWishlistProvider>(context, listen: false);
    setState(() {
      if (newQuantity > 0) {
        cart.cart[index]['quantity'] = newQuantity;  // Update the quantity in the provider
      } else {
        cart.cart.removeAt(index);  // Remove the item from the provider
      }
    });
  }

  void _deleteItem(int index) {
    final cart = Provider.of<CartWishlistProvider>(context, listen: false);
    setState(() {
      cart.cart.removeAt(index);  // Remove item from the provider
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Item removed from cart'),
        backgroundColor: AppTheme.errorRed,
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => CategoryPage()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => WishlistPage()),
        );
        break;
      case 3:
        return;
      case 4:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ProfilePage()),
        );
        break;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cart = Provider.of<CartWishlistProvider>(context).cart;  // Use provider's cart

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundColor,
        appBar: AppBar(
          title: const Text('Cart'),
          automaticallyImplyLeading: false,
          actions: [
            if (cart.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.delete_sweep),
                onPressed: () {
                  setState(() {
                    cart.clear();  // Clear the cart from the provider
                  });
                },
                tooltip: 'Clear Cart',
              ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: cart.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 64,
                      color: AppTheme.neutralGray,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Your cart is empty',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppTheme.neutralGray,
                      ),
                    ),
                  ],
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: cart.length,
                itemBuilder: (context, index) {
                  var item = cart[index];
                  var medicine = item['medicine'];
                  var quantity = item['quantity'];

                  String price = medicine['price'].toString().replaceAll('₹', '');
                  double priceValue = double.tryParse(price) ?? 0.0;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              medicine['image'] ?? 'assets/default_image.png',
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  medicine['name'],
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: AppTheme.textDark,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '₹${priceValue.toStringAsFixed(2)}',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: AppTheme.primaryBlue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.remove_circle_outline,
                                  color: AppTheme.primaryBlue,
                                ),
                                onPressed: () => _updateQuantity(index, quantity - 1),
                              ),
                              Text(
                                quantity.toString(),
                                style: theme.textTheme.titleMedium,
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.add_circle_outline,
                                  color: AppTheme.primaryBlue,
                                ),
                                onPressed: () => _updateQuantity(index, quantity + 1),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.delete,
                                  color: AppTheme.errorRed,
                                  size: 22,
                                ),
                                onPressed: () => _deleteItem(index),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            if (cart.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Amount:',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: AppTheme.textDark,
                            ),
                          ),
                          Text(
                            '₹${totalAmount.toStringAsFixed(2)}',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: AppTheme.primaryBlue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          // Implement checkout functionality
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: const Text('Proceed to Checkout'),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Category'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Wishlist'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}