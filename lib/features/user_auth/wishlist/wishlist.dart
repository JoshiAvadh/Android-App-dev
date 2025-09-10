// wishlist.dart

import 'package:doseup/provider/cart_wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:doseup/features/user_auth/cart/cart.dart';
import 'package:doseup/features/user_auth/home/home.dart';
import 'package:doseup/features/user_auth/category/category.dart';
import 'package:doseup/features/user_auth/profile/profile.dart';
import 'package:doseup/config/theme.dart';
import 'package:provider/provider.dart';

class WishlistPage extends StatefulWidget {
  static List<Map<String, dynamic>> wishlist = [];

  const WishlistPage({Key? key}) : super(key: key);

  @override
  _WishlistPageState createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  int _selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Wishlist'),
      ),
      body: SafeArea(
        child: WishlistPage.wishlist.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.favorite_border,
                size: 64,
                color: AppTheme.neutralGray,
              ),
              const SizedBox(height: 16),
              Text(
                'Your wishlist is empty',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.neutralGray,
                ),
              ),
            ],
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.only(bottom: 8),
          itemCount: WishlistPage.wishlist.length,
          itemBuilder: (context, index) {
            var medicine = WishlistPage.wishlist[index];
            String price = medicine['price'].toString().replaceAll('₹', '');
            double priceValue = double.tryParse(price) ?? 0.0;

            return Dismissible(
              key: Key(medicine['name'] + DateTime.now().toString()),
              direction: DismissDirection.endToStart,
              background: Container(
                color: AppTheme.errorRed,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 16),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (direction) {
                setState(() {
                  WishlistPage.wishlist.removeAt(index);
                });
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Card(
                  elevation: 3.0,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(8),
                    leading: SizedBox(
                      width: 50,
                      height: 50,
                      child: Image.asset(
                        medicine['image'] ?? 'assets/default_image.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      medicine['name'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text('₹${priceValue.toStringAsFixed(2)}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.delete,
                            color: AppTheme.errorRed,
                            size: 22,
                          ),
                          onPressed: () {
                            setState(() {
                              WishlistPage.wishlist.removeAt(index);
                            });
                          },
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.shopping_cart,
                            color: AppTheme.primaryBlue,
                            size: 22,
                          ),
                          onPressed: () {
                            // Add item from wishlist to cart
                            Provider.of<CartWishlistProvider>(context, listen: false)
                                .addToCart(medicine, 1, fromWishlist: true);

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Added to cart'),
                                backgroundColor: AppTheme.accentGreen,
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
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
        return;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => CartPage()),
        );
        break;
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
}